<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Shipments</title>

    <style>

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            background: #f4f6f9;
            color: #333;
            padding: 35px;
        }

        .container {
            max-width: 1500px;
            margin: 0 auto;
        }

        /* Header */

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        .page-header h1 {
            color: #1f2937;
            font-size: 30px;
        }

        .back-btn {
            display: inline-block;
            padding: 11px 18px;
            background: #374151;
            color: #fff;
            text-decoration: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: bold;
            transition: background 0.2s ease;
        }

        .back-btn:hover {
            background: #1f2937;
        }

        /* Card */

        .card {
            background: #fff;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
        }

        /* Error */

        .error-message {
            background: #fee2e2;
            color: #991b1b;
            border: 1px solid #fecaca;
            padding: 12px 15px;
            border-radius: 6px;
            margin-bottom: 20px;
            font-size: 14px;
        }

        /* Table */

        .table-wrapper {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            min-width: 1250px;
            border-collapse: collapse;
        }

        thead {
            background: #1f2937;
            color: #fff;
        }

        th {
            padding: 14px 12px;
            text-align: left;
            font-size: 13px;
            white-space: nowrap;
        }

        td {
            padding: 13px 12px;
            border-bottom: 1px solid #e5e7eb;
            font-size: 14px;
            white-space: nowrap;
        }

        tbody tr:hover {
            background: #f8fafc;
        }

        .shipment-code {
            color: #2563eb;
            font-weight: bold;
        }

        /* Status */

        .status {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .status-payment {
            background: #fef3c7;
            color: #92400e;
        }

        .status-confirmed {
            background: #dbeafe;
            color: #1e40af;
        }

        .status-ready {
            background: #e0e7ff;
            color: #3730a3;
        }

        .status-transit {
            background: #cffafe;
            color: #155e75;
        }

        .status-delivered {
            background: #dcfce7;
            color: #166534;
        }

        .status-completed {
            background: #d1fae5;
            color: #065f46;
        }

        .status-cancelled {
            background: #fee2e2;
            color: #991b1b;
        }

        /* Buttons */

        .action-form {
            display: inline;
        }

        .btn {
            border: none;
            padding: 8px 13px;
            border-radius: 5px;
            color: #fff;
            font-size: 12px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.2s ease;
        }

        .btn-pickup {
            background: #2563eb;
        }

        .btn-pickup:hover {
            background: #1d4ed8;
        }

        .btn-deliver {
            background: #16a34a;
        }

        .btn-deliver:hover {
            background: #15803d;
        }

        .delivered-text {
            display: inline-block;
            padding: 8px 12px;
            border-radius: 5px;
            background: #dcfce7;
            color: #166534;
            font-size: 12px;
            font-weight: bold;
        }

        .no-action {
            color: #9ca3af;
            font-size: 13px;
        }

        /* Empty */

        .empty-message {
            text-align: center;
            padding: 35px;
            color: #6b7280;
            font-size: 15px;
        }

        /* Responsive */

        @media (max-width: 768px) {

            body {
                padding: 20px;
            }

            .page-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

            .page-header h1 {
                font-size: 24px;
            }

            .card {
                padding: 15px;
            }
        }

    </style>

</head>

<body>

<div class="container">

    <div class="page-header">

        <h1>My Shipments</h1>

        <a
            href="${pageContext.request.contextPath}/driver/home"
            class="back-btn">
            ← Back to Dashboard
        </a>

    </div>


    <c:if test="${not empty error}">

        <div class="error-message">
            ${error}
        </div>

    </c:if>


    <div class="card">

        <div class="table-wrapper">

            <table>

                <thead>

                    <tr>
                        <th>Shipment Code</th>
                        <th>Customer ID</th>
                        <th>Cargo ID</th>
                        <th>Warehouse ID</th>
                        <th>Vehicle ID</th>
                        <th>Source</th>
                        <th>Destination</th>
                        <th>Weight</th>
                        <th>Quantity</th>
                        <th>Shipping Cost</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>

                </thead>

                <tbody>

                    <c:choose>

                        <c:when test="${not empty shipmentList}">

                            <c:forEach
                                var="shipment"
                                items="${shipmentList}">

                                <tr>

                                    <td class="shipment-code">
                                        ${shipment.shipmentCode}
                                    </td>

                                    <td>
                                        ${shipment.customerId}
                                    </td>

                                    <td>
                                        ${shipment.cargoId}
                                    </td>

                                    <td>
                                        ${shipment.warehouseId}
                                    </td>

                                    <td>
                                        ${shipment.vehicleId}
                                    </td>

                                    <td>
                                        ${shipment.source}
                                    </td>

                                    <td>
                                        ${shipment.destination}
                                    </td>

                                    <td>
                                        ${shipment.weight}
                                    </td>

                                    <td>
                                        ${shipment.quantity}
                                    </td>

                                    <td>
                                        ${shipment.shippingCost}
                                    </td>

                                    <td>

                                        <c:choose>

                                            <c:when
                                                test="${shipment.status == 'PAYMENT_PENDING'}">

                                                <span class="status status-payment">
                                                    ${shipment.status}
                                                </span>

                                            </c:when>

                                            <c:when
                                                test="${shipment.status == 'CONFIRMED'}">

                                                <span class="status status-confirmed">
                                                    ${shipment.status}
                                                </span>

                                            </c:when>

                                            <c:when
                                                test="${shipment.status == 'READY_FOR_DISPATCH'}">

                                                <span class="status status-ready">
                                                    ${shipment.status}
                                                </span>

                                            </c:when>

                                            <c:when
                                                test="${shipment.status == 'IN_TRANSIT'}">

                                                <span class="status status-transit">
                                                    ${shipment.status}
                                                </span>

                                            </c:when>

                                            <c:when
                                                test="${shipment.status == 'DELIVERED'}">

                                                <span class="status status-delivered">
                                                    ${shipment.status}
                                                </span>

                                            </c:when>

                                            <c:when
                                                test="${shipment.status == 'COMPLETED'}">

                                                <span class="status status-completed">
                                                    ${shipment.status}
                                                </span>

                                            </c:when>

                                            <c:when
                                                test="${shipment.status == 'CANCELLED'}">

                                                <span class="status status-cancelled">
                                                    ${shipment.status}
                                                </span>

                                            </c:when>

                                            <c:otherwise>

                                                <span class="status">
                                                    ${shipment.status}
                                                </span>

                                            </c:otherwise>

                                        </c:choose>

                                    </td>

                                    <td>

                                        <c:if
                                            test="${shipment.status == 'CONFIRMED'}">

                                            <form
                                                method="post"
                                                action="${pageContext.request.contextPath}/driver/shipment/pickup"
                                                class="action-form">

                                                <input
                                                    type="hidden"
                                                    name="shipmentId"
                                                    value="${shipment.shipmentId}">

                                                <button
                                                    type="submit"
                                                    class="btn btn-pickup">
                                                    Pick Up Cargo
                                                </button>

                                            </form>

                                        </c:if>


                                        <c:if
                                            test="${shipment.status == 'IN_TRANSIT'}">

                                            <form
                                                method="post"
                                                action="${pageContext.request.contextPath}/driver/shipment/deliver"
                                                class="action-form">

                                                <input
                                                    type="hidden"
                                                    name="shipmentId"
                                                    value="${shipment.shipmentId}">

                                                <button
                                                    type="submit"
                                                    class="btn btn-deliver">
                                                    Mark as Delivered
                                                </button>

                                            </form>

                                        </c:if>


                                        <c:if
                                            test="${shipment.status == 'DELIVERED'}">

                                            <span class="delivered-text">
                                                ✓ Delivered
                                            </span>

                                        </c:if>


                                        <c:if
                                            test="${shipment.status != 'CONFIRMED'
                                                and shipment.status != 'IN_TRANSIT'
                                                and shipment.status != 'DELIVERED'}">

                                            <span class="no-action">
                                                No action available
                                            </span>

                                        </c:if>

                                    </td>

                                </tr>

                            </c:forEach>

                        </c:when>

                        <c:otherwise>

                            <tr>

                                <td
                                    colspan="12"
                                    class="empty-message">

                                    No shipments assigned to you.

                                </td>

                            </tr>

                        </c:otherwise>

                    </c:choose>

                </tbody>

            </table>

        </div>

    </div>

</div>

</body>

</html>