# VermiRate Calculator — Calculation Methods

## 1. Purpose

This document explains the method used to estimate the amount of fresh vermicompost required to meet a target nitrogen (N) application rate for a given plot area.

## 2. Required Inputs

- Fresh sample weight, including its bag/container (g)
- Oven-dry sample weight, including its bag/container (g)
- Empty bag/container weight (g)
- Nitrogen concentration (% on a dry-matter basis)
- Target nitrogen application rate (kg N/ha)
- Plot area (m²)

**Important:** The empty bag/container weight must be subtracted from both sample measurements to obtain the net sample weights.

## 3. Calculation Procedure

### Step 1: Calculate net fresh sample weight

Net fresh sample weight (g) = Fresh sample and container weight − Empty container weight

### Step 2: Calculate net oven-dry sample weight

Net oven-dry sample weight (g) = Oven-dry sample and container weight − Empty container weight

### Step 3: Calculate dry matter fraction

Dry matter fraction = Net oven-dry sample weight ÷ Net fresh sample weight

### Step 4: Convert nitrogen percentage to a fraction

Nitrogen fraction = Nitrogen concentration (%) ÷ 100

### Step 5: Calculate required dry vermicompost

Required dry vermicompost (kg/ha) = Target nitrogen rate (kg N/ha) ÷ Nitrogen fraction

### Step 6: Calculate required fresh vermicompost

Required fresh vermicompost (kg/ha) = Required dry vermicompost (kg/ha) ÷ Dry matter fraction

### Step 7: Convert to tonnes per hectare

Fresh vermicompost (tonnes/ha) = Fresh vermicompost (kg/ha) ÷ 1,000

### Step 8: Calculate the amount per plot

Fresh vermicompost (kg/plot) = Fresh vermicompost (kg/ha) × Plot area (m²) ÷ 10,000

## 4. Example Calculation

The following example assumes the sample weights are net weights (container weight already removed).

- Net fresh sample weight = 250 g
- Net oven-dry sample weight = 230 g
- Nitrogen concentration = 1.16%
- Target nitrogen rate = 92 kg N/ha
- Plot area = 9 m²

Dry matter fraction:

230 ÷ 250 = 0.92

Nitrogen fraction:

1.16 ÷ 100 = 0.0116

Required dry vermicompost:

92 ÷ 0.0116 = 7,931.03 kg/ha

Required fresh vermicompost:

7,931.03 ÷ 0.92 = 8,620.69 kg/ha

Tonnes per hectare:

8,620.69 ÷ 1,000 = 8.62 tonnes/ha

Amount per 9 m² plot:

8,620.69 × 9 ÷ 10,000 = 7.76 kg/plot

## 5. Input Validation

The calculator should check that:

- All required inputs are provided.
- All sample and container weights are numeric and greater than zero where applicable.
- Net fresh sample weight is greater than zero.
- Net oven-dry sample weight is greater than zero.
- Net oven-dry sample weight does not exceed net fresh sample weight.
- Nitrogen concentration is greater than zero.
- Target nitrogen application rate is greater than zero.
- Plot area is greater than zero.

## 6. Important Assumptions

- Nitrogen concentration is expressed on a dry-matter basis.
- The same empty container weight applies to both measurements, or the appropriate tare weight is used for each.
- The sample is representative of the vermicompost being applied.
- The calculation estimates the amount required to meet the specified nitrogen application rate. It does not independently determine crop nitrogen availability or account for field losses.

## 7. Formula Summary

- Dry matter fraction = Net dry sample weight ÷ Net fresh sample weight
- Nitrogen fraction = Nitrogen percentage ÷ 100
- Dry vermicompost (kg/ha) = Target N rate ÷ Nitrogen fraction
- Fresh vermicompost (kg/ha) = Dry vermicompost ÷ Dry matter fraction
- Fresh vermicompost (tonnes/ha) = Fresh vermicompost (kg/ha) ÷ 1,000
- Fresh vermicompost (kg/plot) = Fresh vermicompost (kg/ha) × Plot area ÷ 10,000