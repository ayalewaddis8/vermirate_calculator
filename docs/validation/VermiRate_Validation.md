# VermiRate Calculator — Validation and Testing

## 1. Purpose
This document describes the basic validation and testing procedures used to check the VermiRate Calculator.

## 2. Calculation Checks
The calculator should be checked to ensure that:

- Input values are entered using the correct units.
- Nitrogen concentration is converted from percentage to fraction correctly.
- Dry matter fraction is calculated correctly.
- Dry and fresh vermicompost requirements are calculated correctly.
- Plot application rates are calculated using the correct plot area.
- Results are displayed with appropriate units.

## 3. Reference Calculation

The following values are used as an illustrative test case:

| Parameter | Value |
|---|---:|
| Nitrogen concentration | 1.16% |
| Dry matter fraction | 0.92 |
| Target nitrogen | 92 kg N/ha |
| Plot area | 9 m² |
| Dry vermicompost requirement | 7,931.03 kg/ha |
| Fresh vermicompost requirement | 8,620.69 kg/ha |
| Fresh vermicompost per plot | 7.76 kg |

## 4. Software Testing

The following checks have been performed:

- Flutter automated tests: passed.
- Flutter code analysis: no issues reported in the previous successful analysis.
- Android release APK build: completed successfully.
- APK installation on an Android device: successful.

## 5. Scientific Limitations

The reference calculation assumes that nitrogen concentration is expressed on a dry-matter basis and that the dry matter fraction is valid.

Sample weights must be net weights or corrected for container tare.

The calculated application rate does not independently account for nitrogen mineralization, plant availability, or field losses.

## 6. Future Validation

Further validation may include comparing calculator outputs with independently calculated laboratory and field application rates.