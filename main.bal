import ballerina/http;

type DiagnosisRequest record {
    string symptomText;
    string vehicleModel?;
};

type DiagnosisResponse record {
    string fault;
    int severity;
    string riskLevel;
    string recommendation;
    int estimatedCostMinLkr;
    int estimatedCostMaxLkr;
};

service / on new http:Listener(8080) {

    resource function get health() returns json {
        return {
            "status": "running",
            "serviceName": "Ignition-AI Ballerina Triage API"
        };
    }

    resource function post diagnose(DiagnosisRequest request) returns DiagnosisResponse {
        string symptoms = request.symptomText.toLowerAscii();

        if symptoms.includes("brake") || symptoms.includes("pedal") {
            return {
                fault: "Brake System Issue",
                severity: 5,
                riskLevel: "High",
                recommendation: "Stop driving immediately. Inspect brake pads, fluid, and hydraulic system.",
                estimatedCostMinLkr: 25000,
                estimatedCostMaxLkr: 180000
            };
        }

        if symptoms.includes("overheat") || symptoms.includes("coolant") || symptoms.includes("temperature") {
            return {
                fault: "Cooling System Failure",
                severity: 4,
                riskLevel: "High",
                recommendation: "Stop vehicle and check coolant level. Possible radiator or water pump issue.",
                estimatedCostMinLkr: 15000,
                estimatedCostMaxLkr: 120000
            };
        }

        if symptoms.includes("smoke") || symptoms.includes("exhaust") {
            return {
                fault: "Engine Combustion Issue",
                severity: 3,
                riskLevel: "Medium",
                recommendation: "Check oil burning or coolant leak. Inspect exhaust smoke color.",
                estimatedCostMinLkr: 10000,
                estimatedCostMaxLkr: 90000
            };
        }

        if symptoms.includes("tire") || symptoms.includes("vibration") || symptoms.includes("pulling") {
            return {
                fault: "Tire or Alignment Issue",
                severity: 3,
                riskLevel: "Medium",
                recommendation: "Check tire wear, pressure, and wheel alignment.",
                estimatedCostMinLkr: 5000,
                estimatedCostMaxLkr: 60000
            };
        }

        return {
            fault: "General Vehicle Fault",
            severity: 2,
            riskLevel: "Low",
            recommendation: "Monitor issue and consult a mechanic if it persists.",
            estimatedCostMinLkr: 3000,
            estimatedCostMaxLkr: 30000
        };
    }
}