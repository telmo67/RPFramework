/*
 * Copyright (C) 2009 - 2019 Xilinx, Inc.
 * All rights reserved.
 *
 * Redistribution and use in source and binary forms, with or without modification,
 * are permitted provided that the following conditions are met:
 *
 * 1. Redistributions of source code must retain the above copyright notice,
 *    this list of conditions and the following disclaimer.
 * 2. Redistributions in binary form must reproduce the above copyright notice,
 *    this list of conditions and the following disclaimer in the documentation
 *    and/or other materials provided with the distribution.
 * 3. The name of the author may not be used to endorse or promote products
 *    derived from this software without specific prior written permission.
 *
 * THIS SOFTWARE IS PROVIDED BY THE AUTHOR ``AS IS'' AND ANY EXPRESS OR IMPLIED
 * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF
 * MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT
 * SHALL THE AUTHOR BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
 * EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
 * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
 * INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
 * CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING
 * IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY
 * OF SUCH DAMAGE.
 *
 */

#include <stdio.h>
#include <string.h>

#include "lwip/err.h"
#include "lwip/tcp.h"
#if defined (__arm__) || defined (__aarch64__)
#include "xil_printf.h"
#endif

// My includes & defines
#include "my_ocm.h"
#include "xil_cache.h"

#define APP_TX_CHUNK_SIZE 1024U

typedef enum {
	TX_IDLE = 0,
	TX_SEND_HEADER = 1,
	TX_SEND_PAYLOAD = 2
} tx_state_t;

static tx_state_t tx_state = TX_IDLE;

static ocm_header_t tx_header;
static const u8 *tx_payload_ptr = NULL;
static u32 tx_payload_remaining = 0;
static int tx_complete = 0;

static struct tcp_pcb *active_client = NULL;
static volatile int tcp_client_connected = 0;

int tcp_send_test_data(void)
{
	const char msg[] = "Hello from RPU independent TCP send\r\n";
	err_t err;

	if (!tcp_client_connected || active_client == NULL) {
		xil_printf("No active TCP client\r\n");
		return -1;
	}

	if (tcp_sndbuf(active_client) < sizeof(msg) - 1) {
		xil_printf("No TCP send buffer space\r\n");
		return -2;
	}

	err = tcp_write(active_client, msg, sizeof(msg) - 1, TCP_WRITE_FLAG_COPY);
	if (err != ERR_OK) {
		xil_printf("tcp_write failed: %d\r\n", err);
		return -3;
	}

	err = tcp_output(active_client);
	if (err != ERR_OK) {
		xil_printf("tcp_output failed: %d\r\n", err);
		return -4;
	}

	xil_printf("Sent test TCP data\r\n");
	return 0;
}

/*int send_ocm_data(ocm_header_t *ocm)
{
	err_t err;
	const u8 *payload_ptr;
	u32 remaining;

	if (ocm == NULL) {
		xil_printf("OCM header is NULL\r\n");
		return -1;
	}

	if (!tcp_client_connected || active_client == NULL) {
		xil_printf("No active TCP client\r\n");
		return -2;
	}

	// Invalidate OCM cache
	Xil_DCacheInvalidateRange((UINTPTR)ocm->bank_base, ocm->payload_size);

	// Send Header
	if (tcp_sndbuf(active_client) < sizeof(ocm_header_t)) {
		xil_printf("No TCP send buffer for header\r\n");
		return 1;
	}

	err = tcp_write(active_client, ocm, sizeof(ocm_header_t), TCP_WRITE_FLAG_COPY);
	if (err != ERR_OK) {
		xil_printf("tcp_write header failed: %d\r\n", err);
		return -3;
	}

	// Send Payload
	payload_ptr = (const u8 *)(UINTPTR)ocm->bank_base;
	remaining = ocm->payload_size;

	while (remaining > 0) {
		u16_t sndbuf;
		u16_t chunk;

		sndbuf = tcp_sndbuf(active_client);
		if (sndbuf == 0U) {
			tcp_output(active_client);
			xil_printf("TCP send buffer full, remaining=%lu\r\n", (unsigned long)remaining);
			return 1;
		}

		chunk = (remaining > APP_TX_CHUNK_SIZE) ? APP_TX_CHUNK_SIZE : (u16_t)remaining;
		if (chunk > sndbuf) {
			chunk = sndbuf;
		}

		err = tcp_write(active_client, payload_ptr, chunk, TCP_WRITE_FLAG_COPY);
		if (err != ERR_OK) {
			tcp_output(active_client);
			xil_printf("tcp_write payload failed: %d, remaining=%lu\r\n", err, (unsigned long)remaining);
			return -4;
		}

		payload_ptr += chunk;
		remaining -= chunk;
	}
	
	err = tcp_output(active_client);
	if (err != ERR_OK) {
		xil_printf("tcp_output failed: %d\r\n", err);
		return -5;
	}

	xil_printf("Sent OCM frame %lu of bank %lu\r\n", (unsigned long)ocm->frame_id, (unsigned long)ocm->bank_id);

	return 0;
}*/

int ocm_transfer_done(void)
{
	if (tx_complete) {
        tx_complete = 0;
        return 1;
    }

    return 0;
}

int start_ocm_transfer(ocm_header_t *ocm)
{
	if (ocm == NULL) {
		xil_printf("OCM header is NULL\r\n");
		return -1;
	}

	if (!tcp_client_connected || active_client == NULL) {
		xil_printf("No active TCP client\r\n");
		return -2;
	}

	if (tx_state != TX_IDLE) {
		xil_printf("TCP transfer already active\r\n");
		return -3;
	}

	tx_header = *ocm;

	// Invalidate OCM cached data
	Xil_DCacheInvalidateRange((UINTPTR)tx_header.bank_base, tx_header.payload_size);

	tx_payload_ptr = (const u8 *)(UINTPTR)tx_header.bank_base;
	tx_payload_remaining = tx_header.payload_size;
	tx_complete = 0;

	tx_state = TX_SEND_HEADER;

	//xil_printf("Started OCM transfer frame %lu of bank %lu with payload %lu\r\n",
	//           (unsigned long)tx_header.frame_id,
	//           (unsigned long)tx_header.bank_id,
	//           (unsigned long)tx_header.payload_size);

	return 0;
}

int transfer_data(void)
{
	err_t err;

	if (!tcp_client_connected || active_client == NULL) {
		tx_state = TX_IDLE;
		return 0;
	}

	switch(tx_state) {
		case TX_IDLE: 
			break;

		case TX_SEND_HEADER:
			if (tcp_sndbuf(active_client) < sizeof(ocm_header_t)) {
				tcp_output(active_client);
				return 0;
			}

			err = tcp_write(active_client, &tx_header, sizeof(ocm_header_t), TCP_WRITE_FLAG_COPY);
			if (err != ERR_OK) {
				xil_printf("tcp_write header failed: %d\r\n", err);
				tx_state = TX_IDLE;
				return -1;
			}

			tx_state = TX_SEND_PAYLOAD;
			break;
		
		case TX_SEND_PAYLOAD:
			while (tx_payload_remaining > 0U) {
				u16_t sndbuf = tcp_sndbuf(active_client);
				u16_t chunk;

				if (sndbuf == 0U) {
					tcp_output(active_client);
					return 0;
				}

				chunk = (tx_payload_remaining > APP_TX_CHUNK_SIZE) ? APP_TX_CHUNK_SIZE : (u16_t)tx_payload_remaining;
				if (chunk > sndbuf) {
					chunk = sndbuf;
				}

				err = tcp_write(active_client, tx_payload_ptr, chunk, TCP_WRITE_FLAG_COPY);
				if (err != ERR_OK) {
					tcp_output(active_client);
					if (err == ERR_MEM) {
						return 0;
					}

					xil_printf("tcp_write payload failed: %d\r\n", err);
					tx_state = TX_IDLE;
					return -2;
				}

				tx_payload_ptr += chunk;
				tx_payload_remaining -= chunk;
			}

			tcp_output(active_client);

			//xil_printf("OCM transfer complete frame %lu bank %lu\r\n",
			//           (unsigned long)tx_header.frame_id,
			//           (unsigned long)tx_header.bank_id);

			tx_state = TX_IDLE;
			tx_complete = 1;
			break;
	
		default:
			xil_printf("Invalid FSM state!\r\n");	
			break;
	}

	return 0;
}

void print_app_header()
{
#if (LWIP_IPV6==0)
	xil_printf("\n\r\n\r-----lwIP TCP echo server ------\n\r");
#else
	xil_printf("\n\r\n\r-----lwIPv6 TCP echo server ------\n\r");
#endif
	xil_printf("TCP client should connect to port 7 to access profiler\n\r");
}

static void err_callback(void *arg, err_t err)
{
	(void)arg;
	(void)err;

	active_client = NULL;
	tcp_client_connected = 0;

	xil_printf("TCP client disconnected/error\r\n");
}

err_t recv_callback(void *arg, struct tcp_pcb *tpcb,
                               struct pbuf *p, err_t err)
{
	(void)arg;
	(void)err;

	/* do not read the packet if we are not in ESTABLISHED state */
	if (!p) {
		if (tpcb == active_client) {
			active_client = NULL;
			tcp_client_connected = 0;
		}
		tcp_close(tpcb);
		tcp_recv(tpcb, NULL);
		return ERR_OK;
	}

	/* indicate that the packet has been received */
	tcp_recved(tpcb, p->len);

	/* free the received pbuf */
	pbuf_free(p);

	return ERR_OK;
}

err_t accept_callback(void *arg, struct tcp_pcb *newpcb, err_t err)
{
	static int connection = 1;

	(void)arg;
	(void)err;

	active_client = newpcb;
	tcp_client_connected = 1;

	tcp_recv(newpcb, recv_callback);
	tcp_err(newpcb, err_callback);

	tcp_arg(newpcb, (void *)(UINTPTR)connection);
	connection++;

	xil_printf("TCP client connected\r\n");

	return ERR_OK;
}


int start_application()
{
	struct tcp_pcb *pcb;
	err_t err;
	unsigned port = 7;

	/* create new TCP PCB structure */
	pcb = tcp_new_ip_type(IPADDR_TYPE_ANY);
	if (!pcb) {
		xil_printf("Error creating PCB. Out of Memory\n\r");
		return -1;
	}

	/* bind to specified @port */
	err = tcp_bind(pcb, IP_ANY_TYPE, port);
	if (err != ERR_OK) {
		xil_printf("Unable to bind to port %d: err = %d\n\r", port, err);
		return -2;
	}

	/* we do not need any arguments to callback functions */
	tcp_arg(pcb, NULL);

	/* listen for connections */
	pcb = tcp_listen(pcb);
	if (!pcb) {
		xil_printf("Out of memory while tcp_listen\n\r");
		return -3;
	}

	/* specify callback to use for incoming connections */
	tcp_accept(pcb, accept_callback);

	xil_printf("TCP profiler server started @ port %d\n\r", port);

	return 0;
}
