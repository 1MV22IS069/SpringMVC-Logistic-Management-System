<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Edit Vehicle</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: #f4f6f9;
            color: #333;
        }

        .container {
            width: 90%;
            max-width: 700px;
            margin: 50px auto;
        }

        .card {
            background: #ffffff;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
        }

        .header {
            margin-bottom: 25px;
            border-bottom: 1px solid #e5e7eb;
            padding-bottom: 15px;
        }

        .header h1 {
            margin: 0;
            color: #1f2937;
            font-size: 28px;
        }

        .header p {
            margin: 8px 0 0;
            color: #6b7280;
            font-size: 14px;
        }

        .error {
            background: #fee2e2;
            color: #b91c1c;
            border: 1px solid #fecaca;
            padding: 12px 15px;
            border-radius: 6px;
            margin-bottom: 20px;
        }

        .vehicle-info {
            background: #f9fafb;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 18px;
            margin-bottom: 25px;
        }

        .info-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px solid #e5e7eb;
        }

        .info-row:last-child {
            border-bottom: none;
        }

        .info-label {
            font-weight: bold;
            color: #6b7280;
        }

        .info-value {
            color: #111827;
            font-weight: 500;
        }

        .status {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            background: #dcfce7;
            color: #166534;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #374151;
        }

        input[type="text"],
        input[type="number"] {
            width: 100%;
            padding: 11px 12px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            font-size: 15px;
            background: #ffffff;
            transition: border-color 0.2s, box-shadow 0.2s;
        }

        input[type="text"]:focus,
        input[type="number"]:focus {
            outline: none;
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        .readonly-field {
            background: #f3f4f6;
            cursor: not-allowed;
        }

        .actions {
            display: flex;
            gap: 12px;
            margin-top: 25px;
        }

        .btn {
            display: inline-block;
            padding: 11px 20px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: bold;
            text-decoration: none;
            cursor: pointer;
            text-align: center;
        }

        .btn-primary {
            background: #2563eb;
            color: #ffffff;
        }

        .btn-primary:hover {
            background: #1d4ed8;
        }

        .btn-secondary {
            background: #e5e7eb;
            color: #374151;
        }

        .btn-secondary:hover {
            background: #d1d5db;
        }

        @media (max-width: 600px) {

            .container {
                width: 95%;
                margin: 25px auto;
            }

            .card {
                padding: 20px;
            }

            .info-row {
                flex-direction: column;
                align-items: flex-start;
                gap: 5px;
            }

            .actions {
                flex-direction: column;
            }

            .btn {
                width: 100%;
            }
        }

    </style>

</head>

<body>

<div class="container">

    <div class="card">

        <!-- Header -->
        <div class="header">

            <h1>Edit Vehicle</h1>

            <p>
                Update the vehicle information below.
            </p>

        </div>


        <!-- Error Message -->
        <c:if test="${not empty error}">

            <div class="error">
                ${error}
            </div>

        </c:if>


        <!-- Vehicle Information -->
        <div class="vehicle-info">

            <div class="info-row">

                <span class="info-label">
                    Vehicle Code
                </span>

                <span class="info-value">
                    ${vehicle.vehicleCode}
                </span>

            </div>


            <div class="info-row">

                <span class="info-label">
                    Status
                </span>

                <span class="status">
                    ${vehicle.status}
                </span>

            </div>


            <div class="info-row">

                <span class="info-label">
                    Driver
                </span>

                <span class="info-value">

                    <c:choose>

                        <c:when test="${not empty vehicle.driverId}">
                            Driver ID: ${vehicle.driverId}
                        </c:when>

                        <c:otherwise>
                            Not Assigned
                        </c:otherwise>

                    </c:choose>

                </span>

            </div>

        </div>


        <!-- Edit Form -->
        <form method="post"
              action="${pageContext.request.contextPath}/admin/vehicle/edit">

            <input type="hidden"
                   name="vehicleId"
                   value="${vehicle.vehicleId}" />


            <!-- Registration Number -->
            <div class="form-group">

                <label for="registrationNumber">
                    Registration Number
                </label>

                <input type="text"
                       id="registrationNumber"
                       name="registrationNumber"
                       value="${vehicle.registrationNumber}"
                       required />

            </div>


            <!-- Vehicle Type -->
            <div class="form-group">

                <label for="vehicleType">
                    Vehicle Type
                </label>

                <input type="text"
                       id="vehicleType"
                       name="vehicleType"
                       value="${vehicle.vehicleType}"
                       required />

            </div>


            <!-- Capacity -->
            <div class="form-group">

                <label for="capacity">
                    Capacity
                </label>

                <input type="number"
                       id="capacity"
                       name="capacity"
                       value="${vehicle.capacity}"
                       step="0.01"
                       min="0.01"
                       required />

            </div>


            <!-- Buttons -->
            <div class="actions">

                <button type="submit"
                        class="btn btn-primary">
                    Update Vehicle
                </button>

                <a href="${pageContext.request.contextPath}/admin/vehicle"
                   class="btn btn-secondary">
                    Cancel
                </a>

            </div>

        </form>

    </div>

</div>

</body>

</html>