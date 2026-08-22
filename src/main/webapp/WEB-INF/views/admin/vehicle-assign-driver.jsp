<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">
    <title>Assign Driver</title>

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

        .header h2 {
            margin: 0;
            color: #1f2937;
            font-size: 26px;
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

        .section-title {
            font-size: 18px;
            margin-bottom: 15px;
            color: #374151;
        }

        .vehicle-details {
            background: #f9fafb;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 18px;
            margin-bottom: 25px;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #e5e7eb;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-label {
            font-weight: bold;
            color: #6b7280;
        }

        .detail-value {
            color: #111827;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
            color: #374151;
        }

        select {
            width: 100%;
            padding: 11px 12px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            font-size: 15px;
            background: #ffffff;
            cursor: pointer;
        }

        select:focus {
            outline: none;
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        .actions {
            display: flex;
            gap: 12px;
            margin-top: 25px;
        }

        .btn {
            border: none;
            border-radius: 6px;
            padding: 11px 20px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            text-align: center;
        }

        .btn-primary {
            background: #2563eb;
            color: white;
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

        .empty-message {
            color: #6b7280;
            font-size: 14px;
            padding: 10px 0;
        }

        @media (max-width: 600px) {

            .container {
                width: 95%;
                margin: 25px auto;
            }

            .card {
                padding: 20px;
            }

            .detail-row {
                flex-direction: column;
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

        <div class="header">
            <h2>Assign Driver to Vehicle</h2>
            <p>Select an available driver to assign to this vehicle.</p>
        </div>


        <!-- Error Message -->
        <c:if test="${not empty error}">
            <div class="error">
                ${error}
            </div>
        </c:if>


        <!-- Vehicle Details -->
        <h3 class="section-title">Vehicle Details</h3>

        <div class="vehicle-details">

            <div class="detail-row">
                <span class="detail-label">Vehicle Code</span>
                <span class="detail-value">
                    ${vehicle.vehicleCode}
                </span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Registration Number</span>
                <span class="detail-value">
                    ${vehicle.registrationNumber}
                </span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Vehicle Type</span>
                <span class="detail-value">
                    ${vehicle.vehicleType}
                </span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Capacity</span>
                <span class="detail-value">
                    ${vehicle.capacity}
                </span>
            </div>

        </div>


        <!-- Assign Driver Form -->
        <form method="post"
              action="${pageContext.request.contextPath}/admin/vehicle/assign-driver">

            <input type="hidden"
                   name="vehicleId"
                   value="${vehicle.vehicleId}">


            <div class="form-group">

                <label for="driverId">
                    Select Driver
                </label>

                <select id="driverId"
                        name="driverId"
                        required>

                    <option value="">
                        -- Select Driver --
                    </option>

                    <c:choose>

                        <c:when test="${not empty driverList}">

                            <c:forEach var="driver" items="${driverList}">

                                <option value="${driver.driverId}">
                                    ${driver.driverCode} -
                                    ${driver.driverName}
                                </option>

                            </c:forEach>

                        </c:when>

                        <c:otherwise>

                            <option value="" disabled>
                                No available drivers
                            </option>

                        </c:otherwise>

                    </c:choose>

                </select>

            </div>


            <div class="actions">

                <button type="submit"
                        class="btn btn-primary">
                    Assign Driver
                </button>

                <a href="${pageContext.request.contextPath}/admin/vehicle"
                   class="btn btn-secondary">
                    Back to Vehicles
                </a>

            </div>

        </form>

    </div>

</div>

</body>
</html>