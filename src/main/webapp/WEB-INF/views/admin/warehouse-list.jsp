<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Warehouse Management</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: #f4f6f8;
            color: #1f2937;
        }

        .header {
            background: #1f2937;
            color: white;
            padding: 22px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h1 {
            margin: 0;
            font-size: 26px;
        }

        .header p {
            margin: 5px 0 0;
            color: #d1d5db;
            font-size: 14px;
        }

        .container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 25px;
        }

        .page-title {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        .page-title h2 {
            margin: 0;
            font-size: 24px;
        }

        .receive-btn {
            display: inline-block;
            background: #2563eb;
            color: white;
            padding: 11px 20px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
            transition: background 0.2s ease;
        }

        .receive-btn:hover {
            background: #1d4ed8;
        }

        .card {
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead {
            background: #f3f4f6;
        }

        th {
            text-align: left;
            padding: 15px;
            font-size: 14px;
            color: #374151;
            border-bottom: 2px solid #e5e7eb;
        }

        td {
            padding: 15px;
            border-bottom: 1px solid #e5e7eb;
            color: #4b5563;
            font-size: 14px;
        }

        tbody tr:hover {
            background: #f9fafb;
        }

        .status {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            background: #dcfce7;
            color: #166534;
            font-size: 12px;
            font-weight: bold;
        }

        .empty {
            text-align: center;
            padding: 40px;
            color: #6b7280;
        }

        .back-link {
            display: inline-block;
            margin-top: 20px;
            color: #2563eb;
            text-decoration: none;
            font-weight: bold;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        @media (max-width: 768px) {

            .header {
                padding: 20px;
            }

            .container {
                margin: 25px auto;
                padding: 0 15px;
            }

            .page-title {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

            .card {
                padding: 15px;
            }

            th,
            td {
                padding: 10px;
                white-space: nowrap;
            }

        }

    </style>

</head>

<body>

    <div class="header">

        <div>
            <h1>Logistics Management System</h1>
            <p>Warehouse Management</p>
        </div>

    </div>


    <div class="container">

        <div class="page-title">

            <div>
                <h2>Warehouse Records</h2>
            </div>

            <a class="receive-btn"
               href="${pageContext.request.contextPath}/admin/warehouse/receive">
                + Receive Cargo
            </a>

        </div>


        <div class="card">

            <table>

                <thead>

                    <tr>
                        <th>Warehouse Code</th>
                        <th>Cargo ID</th>
                        <th>Arrival Date</th>
                        <th>Storage Location</th>
                        <th>Status</th>
                    </tr>

                </thead>

                <tbody>

                    <c:choose>

                        <c:when test="${not empty warehouseList}">

                            <c:forEach var="warehouse" items="${warehouseList}">

                                <tr>

                                    <td>
                                        ${warehouse.warehouseCode}
                                    </td>

                                    <td>
                                        ${warehouse.cargoId}
                                    </td>

                                    <td>
                                        ${warehouse.arrivalDate}
                                    </td>

                                    <td>
                                        ${warehouse.storageLocation}
                                    </td>

                                    <td>
                                        <span class="status">
                                            ${warehouse.status}
                                        </span>
                                    </td>

                                </tr>

                            </c:forEach>

                        </c:when>

                        <c:otherwise>

                            <tr>
                                <td colspan="5" class="empty">
                                    No warehouse records found.
                                </td>
                            </tr>

                        </c:otherwise>

                    </c:choose>

                </tbody>

            </table>

        </div>


        <a class="back-link"
           href="${pageContext.request.contextPath}/admin/dashboard">
            ← Back to Admin Dashboard
        </a>

    </div>

</body>

</html>