<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Create Shipment</title>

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
            max-width: 800px;
            margin: 45px auto;
        }

        .card {
            background: #ffffff;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
        }

        .header {
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 1px solid #e5e7eb;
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
            margin-bottom: 25px;
        }

        .step {
            margin-bottom: 25px;
            padding: 20px;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            background: #ffffff;
        }

        .step-title {
            display: flex;
            align-items: center;
            gap: 10px;
            margin: 0 0 18px;
            color: #374151;
            font-size: 18px;
        }

        .step-number {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background: #2563eb;
            color: #ffffff;
            font-size: 14px;
            font-weight: bold;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #374151;
            font-weight: bold;
        }

        select {
            width: 100%;
            padding: 11px 12px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            background: #ffffff;
            color: #111827;
            font-size: 15px;
            cursor: pointer;
        }

        select:focus {
            outline: none;
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        select:disabled {
            background: #f3f4f6;
            color: #6b7280;
            cursor: not-allowed;
        }

        .info-box {
            background: #eff6ff;
            border: 1px solid #bfdbfe;
            color: #1e40af;
            border-radius: 6px;
            padding: 12px 15px;
            margin-top: 10px;
            font-size: 14px;
        }

        .selected-info {
            background: #f9fafb;
            border: 1px solid #e5e7eb;
            border-radius: 6px;
            padding: 12px 15px;
            margin-top: 10px;
            color: #374151;
        }

        .selected-info strong {
            color: #111827;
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
            text-align: center;
            cursor: pointer;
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

        .btn-submit {
            width: 100%;
            padding: 13px;
            font-size: 15px;
            background: #16a34a;
            color: #ffffff;
        }

        .btn-submit:hover {
            background: #15803d;
        }

        .divider {
            height: 1px;
            background: #e5e7eb;
            margin: 25px 0;
        }

        .required {
            color: #dc2626;
        }

        @media (max-width: 600px) {

            .container {
                width: 95%;
                margin: 25px auto;
            }

            .card {
                padding: 20px;
            }

            .step {
                padding: 16px;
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

        <!-- Page Header -->
        <div class="header">

            <h1>Create Shipment</h1>

            <p>
                Select a customer and cargo, then provide the shipment details.
            </p>

        </div>


        <!-- Error Message -->
        <c:if test="${not empty error}">

            <div class="error">
                ${error}
            </div>

        </c:if>


        <!-- STEP 1: Customer -->
        <div class="step">

            <h3 class="step-title">

                <span class="step-number">1</span>

                Select Customer

            </h3>

            <form method="get"
                  action="${pageContext.request.contextPath}/admin/shipment/add">

                <div class="form-group">

                    <label for="customerId">
                        Customer <span class="required">*</span>
                    </label>

                    <select id="customerId"
                            name="customerId"
                            onchange="this.form.submit()">

                        <option value="">
                            -- Select Customer --
                        </option>

                        <c:forEach var="customer" items="${customerList}">

                            <option value="${customer.customerId}"
                                <c:if test="${customer.customerId == shipment.customerId}">
                                    selected
                                </c:if>>

                                ${customer.customerCode} -
                                ${customer.fullName}

                            </option>

                        </c:forEach>

                    </select>

                </div>

            </form>

        </div>


        <!-- STEP 2: Cargo -->
        <div class="step">

            <h3 class="step-title">

                <span class="step-number">2</span>

                Select Cargo

            </h3>

            <form method="get"
                  action="${pageContext.request.contextPath}/admin/shipment/add">

                <input type="hidden"
                       name="customerId"
                       value="${shipment.customerId}">

                <div class="form-group">

                    <label for="cargoId">
                        Cargo <span class="required">*</span>
                    </label>

                    <select id="cargoId"
                            name="cargoId"
                            onchange="this.form.submit()">

                        <option value="">
                            -- Select Cargo --
                        </option>

                        <c:forEach var="cargo" items="${cargoList}">

                            <option value="${cargo.cargoId}"
                                <c:if test="${cargo.cargoId == shipment.cargoId}">
                                    selected
                                </c:if>>

                                ${cargo.cargoCode} -
                                ${cargo.description}

                            </option>

                        </c:forEach>

                    </select>

                </div>

            </form>

        </div>


        <!-- STEP 3: Shipment Details -->
        <div class="step">

            <h3 class="step-title">

                <span class="step-number">3</span>

                Shipment Details

            </h3>


            <form method="post"
                  action="${pageContext.request.contextPath}/admin/shipment/add">


                <!-- Selected Customer -->
                <input type="hidden"
                       name="customerId"
                       value="${shipment.customerId}">


                <!-- Selected Cargo -->
                <input type="hidden"
                       name="cargoId"
                       value="${shipment.cargoId}">


                <!-- Warehouse -->
                <div class="form-group">

                    <label for="warehouseId">
                        Warehouse
                    </label>

                    <select id="warehouseId"
                            disabled>

                        <option value="">
                            -- Select Cargo First --
                        </option>

                        <c:if test="${warehouse != null}">

                            <option value="${warehouse.warehouseId}"
                                    selected>

                                ${warehouse.warehouseCode} -
                                ${warehouse.storageLocation}

                            </option>

                        </c:if>

                    </select>


                    <!-- Send warehouse ID to controller -->
                    <c:if test="${warehouse != null}">

                        <input type="hidden"
                               name="warehouseId"
                               value="${warehouse.warehouseId}">

                    </c:if>


                    <c:if test="${warehouse == null}">

                        <div class="info-box">
                            Select cargo first to load its warehouse.
                        </div>

                    </c:if>

                </div>


                <div class="divider"></div>


                <!-- Vehicle -->
                <div class="form-group">

                    <label for="vehicleId">
                        Vehicle <span class="required">*</span>
                    </label>

                    <select id="vehicleId"
                            name="vehicleId"
                            required>

                        <option value="">
                            -- Select Vehicle --
                        </option>

                        <c:forEach var="vehicle" items="${vehicleList}">

                            <option value="${vehicle.vehicleId}">

                                ${vehicle.vehicleCode} -
                                ${vehicle.registrationNumber}

                            </option>

                        </c:forEach>

                    </select>

                </div>


                <!-- Submit -->
                <div class="actions">

                    <button type="submit"
                            class="btn btn-submit">

                        Create Shipment

                    </button>

                    <a href="${pageContext.request.contextPath}/admin/shipment"
                       class="btn btn-secondary">

                        Cancel

                    </a>

                </div>

            </form>

        </div>

    </div>

</div>

</body>

</html>