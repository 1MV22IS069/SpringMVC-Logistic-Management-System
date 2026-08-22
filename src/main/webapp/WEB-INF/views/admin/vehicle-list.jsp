<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>

<head>

    <title>Vehicle Management</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            margin: 0;
            color: #1f2937;
        }

        .header {
            background-color: #1f2937;
            color: white;
            padding: 25px 40px;
        }

        .header h1 {
            margin: 0;
        }

        .container {
            width: 95%;
            max-width: 1300px;
            margin: 40px auto;
        }

        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        .top-bar h2 {
            margin: 0;
        }

        .btn {
            display: inline-block;
            padding: 9px 14px;
            border: none;
            border-radius: 6px;
            text-decoration: none;
            color: white;
            font-weight: bold;
            cursor: pointer;
            font-size: 13px;
        }

        .btn-primary {
            background-color: #2563eb;
        }

        .btn-success {
            background-color: #16a34a;
        }

        .btn-warning {
            background-color: #d97706;
        }

        .btn-danger {
            background-color: #dc2626;
        }

        .btn-secondary {
            background-color: #6b7280;
        }

        .btn:hover {
            opacity: 0.9;
        }

        .message {
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 6px;
            background-color: #fee2e2;
            color: #991b1b;
            border-left: 5px solid #dc2626;
        }

        .table-container {
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead {
            background-color: #1f2937;
            color: white;
        }

        th {
            padding: 14px;
            text-align: left;
            white-space: nowrap;
        }

        td {
            padding: 14px;
            border-bottom: 1px solid #e5e7eb;
            vertical-align: middle;
        }

        tbody tr:hover {
            background-color: #f9fafb;
        }

        .status {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .status-active {
            background-color: #dcfce7;
            color: #166534;
        }

        .status-inactive {
            background-color: #fee2e2;
            color: #991b1b;
        }

        .assigned {
            color: #166534;
            font-weight: bold;
        }

        .not-assigned {
            color: #6b7280;
            font-style: italic;
        }

        .actions {
            min-width: 280px;
        }

        .action-row {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            align-items: center;
        }

        .action-row form {
            margin: 0;
        }

        .empty-message {
            text-align: center;
            padding: 30px;
            color: #6b7280;
        }

        .footer {
            margin-top: 25px;
        }

    </style>

</head>


<body>


    <div class="header">

        <h1>Vehicle Management</h1>

    </div>


    <div class="container">


        <div class="top-bar">

            <h2>Vehicles</h2>

            <a class="btn btn-primary"
               href="${pageContext.request.contextPath}/admin/vehicle/add">

                + Register New Vehicle

            </a>

        </div>


        <c:if test="${not empty error}">

            <div class="message">
                ${error}
            </div>

        </c:if>


        <div class="table-container">

            <table>

                <thead>

                    <tr>

                        <th>Vehicle Code</th>

                        <th>Registration Number</th>

                        <th>Type</th>

                        <th>Capacity</th>

                        <th>Status</th>

                        <th>Driver</th>

                        <th>Actions</th>

                    </tr>

                </thead>


                <tbody>


                    <c:choose>


                        <c:when test="${not empty vehicleList}">


                            <c:forEach var="vehicle"
                                       items="${vehicleList}">


                                <tr>


                                    <td>

                                        <strong>
                                            ${vehicle.vehicleCode}
                                        </strong>

                                    </td>


                                    <td>
                                        ${vehicle.registrationNumber}
                                    </td>


                                    <td>
                                        ${vehicle.vehicleType}
                                    </td>


                                    <td>
                                        ${vehicle.capacity}
                                    </td>


                                    <!-- STATUS -->

                                    <td>

                                        <c:choose>

                                            <c:when test="${vehicle.active}">

                                                <span class="status status-active">
                                                    ${vehicle.status}
                                                </span>

                                            </c:when>

                                            <c:otherwise>

                                                <span class="status status-inactive">
                                                    ${vehicle.status}
                                                </span>

                                            </c:otherwise>

                                        </c:choose>

                                    </td>


                                    <!-- DRIVER -->

                                    <td>

                                        <c:choose>

                                            <c:when test="${not empty vehicle.driverId}">

                                                <span class="assigned">

                                                    Driver ID:
                                                    ${vehicle.driverId}

                                                </span>

                                            </c:when>


                                            <c:otherwise>

                                                <span class="not-assigned">

                                                    Not Assigned

                                                </span>

                                            </c:otherwise>

                                        </c:choose>

                                    </td>


                                    <!-- ACTIONS -->

                                    <td class="actions">


                                        <div class="action-row">


                                            <!-- EDIT -->

                                            <a class="btn btn-warning"
                                               href="${pageContext.request.contextPath}/admin/vehicle/edit/${vehicle.vehicleId}">

                                                Edit

                                            </a>


                                            <!-- ASSIGN / UNASSIGN -->

                                            <c:choose>


                                                <c:when test="${empty vehicle.driverId}">


                                                    <a class="btn btn-success"
                                                       href="${pageContext.request.contextPath}/admin/vehicle/assign-driver/${vehicle.vehicleId}">

                                                        Assign Driver

                                                    </a>


                                                </c:when>


                                                <c:otherwise>


                                                    <form method="post"
                                                          action="${pageContext.request.contextPath}/admin/vehicle/unassign-driver/${vehicle.vehicleId}">

                                                        <button type="submit"
                                                                class="btn btn-secondary"
                                                                onclick="return confirm('Unassign the driver from this vehicle?');">

                                                            Unassign Driver

                                                        </button>

                                                    </form>


                                                </c:otherwise>


                                            </c:choose>


                                            <!-- DEACTIVATE -->

                                            <form method="post"
                                                  action="${pageContext.request.contextPath}/admin/vehicle/delete/${vehicle.vehicleId}">

                                                <button type="submit"
                                                        class="btn btn-danger"
                                                        onclick="return confirm('Deactivate this vehicle?');">

                                                    Deactivate

                                                </button>

                                            </form>


                                        </div>


                                    </td>


                                </tr>


                            </c:forEach>


                        </c:when>


                        <c:otherwise>


                            <tr>

                                <td colspan="7"
                                    class="empty-message">

                                    No vehicles found.

                                </td>

                            </tr>


                        </c:otherwise>


                    </c:choose>


                </tbody>

            </table>

        </div>


        <div class="footer">

            <a class="btn btn-secondary"
               href="${pageContext.request.contextPath}/admin/dashboard">

                ← Back to Dashboard

            </a>

        </div>


    </div>


</body>

</html>