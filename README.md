# Ignition-AI Ballerina Triage API

## Overview

This project is a lightweight vehicle fault diagnosis REST API built using Ballerina and inspired by my final year project, Ignition-AI.

The system demonstrates how WSO2 Ballerina can be used to build cloud-native backend services and structured API-driven applications for real-world problem domains.

---

## Features

- REST API built using Ballerina
- Rule-based vehicle fault diagnosis
- JSON request and response handling
- Severity and risk classification
- Repair cost estimation
- Health check endpoint

---

## API Endpoints

### Health Endpoint

#### Request

```http
GET /health
```

#### Response

```json
{
  "status": "running",
  "serviceName": "Ignition-AI Ballerina Triage API"
}
```

---

### Vehicle Diagnosis Endpoint

#### Request

```http
POST /diagnose
```

#### Example Request Body

```json
{
  "symptomText": "My brake pedal feels soft and the car takes longer to stop"
}
```

#### Example Response

```json
{
  "fault": "Brake System Issue",
  "severity": 5,
  "riskLevel": "High",
  "recommendation": "Stop driving immediately. Inspect brake pads, fluid, and hydraulic system.",
  "estimatedCostMinLkr": 25000,
  "estimatedCostMaxLkr": 180000
}
```

---

## Technologies Used

- Ballerina
- REST APIs
- JSON
- Cloud-native backend services

---

## Running the Project

### Prerequisites

Install Ballerina:
https://ballerina.io/downloads/

---

### Run the API

```bash
bal run
```

The service will start on:

```text
http://localhost:8080
```

---

## Testing the API

### Health Check

```powershell
curl http://localhost:8080/health
```

### Diagnosis Request

```powershell
Invoke-WebRequest -Uri "http://localhost:8080/diagnose" `
-Method POST `
-Headers @{"Content-Type"="application/json"} `
-Body '{"symptomText":"My brake pedal feels soft and the car takes longer to stop"}'
```

---

## Project Motivation

This project was developed to explore how WSO2 Ballerina can be used to create service-oriented and cloud-native applications in the automotive diagnostics domain.

It also serves as a lightweight companion prototype to my final year project, Ignition-AI.

---

## Future Improvements

- Machine learning model integration
- Database support
- Docker containerization
- Deployment with WSO2 Choreo
- Authentication using Asgardeo
- Logging and monitoring improvements


---

## Screenshots

### API Running

![API Running](screenshots/run.png)

### Diagnosis Response

![Diagnosis Response](screenshots/diagnose.png)