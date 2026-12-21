# sca-tool

## Repo Structure 

**logs**
- For the samples

**results**
- Output results

**tools**
- `heatmap.py`: Tool for plotting the channel matrix 

## Requirements 

### 1. Install Java

```bash
sudo apt install default-jre 
```

### 2. Python Packages

```bash
sudo apt install python3-seaborn
```

### 3. Gnuplot

```bash
sudo apt install gnuplot-x11 
```

## Run

**Generic Run:**

```bash
./1-measure-channel.sh
```

### For personalized run 

**To clean results:**

```bash
./1-measure-channel.sh -c
```

**Define input file:**

Only channel capacity
```bash
./1-measure-channel.sh -i path_to_file  -ca
```

Only matrix
```bash
./1-measure-channel.sh -i path_to_file -m
```
