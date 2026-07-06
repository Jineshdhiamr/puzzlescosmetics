@extends('layout.top-head')
@section('content')
    @if($errors->has('phone_number'))
        <div class="alert alert-danger alert-dismissible text-center">
            <button type="button" class="close" data-dismiss="alert" aria-label="Close"><span
                    aria-hidden="true">&times;</span></button>{{ $errors->first('phone_number') }}
        </div>
    @endif
    @if(session()->has('message'))
        <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button>{!! session()->get('message') !!}
            @if(session('whatsapp_number') && session('whatsapp_message'))
                <br><br><a href="https://wa.me/{{ session('whatsapp_number') }}?text={{ urlencode(session('whatsapp_message')) }}" target="_blank" class="btn btn-success" style="display: inline-block; width: auto;"><i class="fa fa-whatsapp"></i> Send Bill to WhatsApp</a>
            @endif
        </div>
    @endif
    @if(session()->has('not_permitted'))
        <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
    @endif
    <!-- Side Navbar -->
    <nav class="side-navbar shrink">
        <div class="side-navbar-wrapper">
            <!-- Sidebar Header    -->
            <!-- Sidebar Navigation Menus-->
            <div class="main-menu">
                <ul id="side-main-menu" class="side-menu list-unstyled">
                    <li><a href="{{url('/')}}"> <i class="dripicons-meter"></i><span>dashboard</span></a>
                    </li>
                    <?php
    $role = DB::table('roles')->find(Auth::user()->role_id);
    $index_permission = DB::table('permissions')->where('name', 'products-index')->first();
    $index_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $index_permission->id],
        ['role_id', $role->id]
    ])->first();

    $print_barcode = DB::table('permissions')->where('name', 'print_barcode')->first();
    $print_barcode_active = DB::table('role_has_permissions')->where([
        ['permission_id', $print_barcode->id],
        ['role_id', $role->id]
    ])->first();

    $stock_count = DB::table('permissions')->where('name', 'stock_count')->first();
    $stock_count_active = DB::table('role_has_permissions')->where([
        ['permission_id', $stock_count->id],
        ['role_id', $role->id]
    ])->first();

    $adjustment = DB::table('permissions')->where('name', 'adjustment')->first();
    $adjustment_active = DB::table('role_has_permissions')->where([
        ['permission_id', $adjustment->id],
        ['role_id', $role->id]
    ])->first();
                                                                                                      ?>

                    <li><a href="#product" aria-expanded="false" data-toggle="collapse"> <i
                                class="dripicons-list"></i><span>product</span><span></a>
                        <ul id="product" class="collapse list-unstyled ">
                            <li id="category-menu"><a href="{{route('category.index')}}">category</a></li>
                            @if($index_permission_active)
                                                    <li id="product-list-menu"><a href="{{route('products.index')}}">product_list</a>
                                                    </li>
                                                    <?php
                                $add_permission = DB::table('permissions')->where('name', 'products-add')->first();
                                $add_permission_active = DB::table('role_has_permissions')->where([
                                    ['permission_id', $add_permission->id],
                                    ['role_id', $role->id]
                                ])->first();
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  ?>
                                                    @if($add_permission_active)
                                                        <li id="product-create-menu"><a href="{{route('products.create')}}">add_product</a></li>
                                                    @endif
                            @endif
                            @if($print_barcode_active)
                                <li id="printBarcode-menu"><a href="{{route('product.printBarcode')}}">print_barcode</a></li>
                            @endif
                            @if($adjustment_active)
                                <li id="adjustment-list-menu"><a href="{{route('qty_adjustment.index')}}">Adjustment List</a>
                                </li>
                                <li id="adjustment-create-menu"><a href="{{route('qty_adjustment.create')}}">Add Adjustment</a>
                                </li>
                            @endif
                            @if($stock_count_active)
                                <li id="stock-count-menu"><a href="{{route('stock-count.index')}}">Stock Count</a></li>
                            @endif
                        </ul>
                    </li>
                    <?php
    $index_permission = DB::table('permissions')->where('name', 'purchases-index')->first();
    $index_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $index_permission->id],
        ['role_id', $role->id]
    ])->first();
                                                                                                      ?>
                    @if($index_permission_active)
                                    <li><a href="#purchase" aria-expanded="false" data-toggle="collapse"> <i
                                                class="dripicons-card"></i><span>Purchase</span></a>
                                        <ul id="purchase" class="collapse list-unstyled ">
                                            <li id="purchase-list-menu"><a href="{{route('purchases.index')}}">Purchase List</a></li>
                                            <?php
                        $add_permission = DB::table('permissions')->where('name', 'purchases-add')->first();
                        $add_permission_active = DB::table('role_has_permissions')->where([
                            ['permission_id', $add_permission->id],
                            ['role_id', $role->id]
                        ])->first();
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              ?>
                                            @if($add_permission_active)
                                                <li id="purchase-create-menu"><a href="{{route('purchases.create')}}">Add Purchase</a></li>
                                                <li id="purchase-import-menu"><a href="{{url('purchases/purchase_by_csv')}}">Import Purchase By
                                                        CSV</a>
                                                </li>
                                            @endif
                                        </ul>
                                    </li>
                    @endif
                    <?php
    $index_permission = DB::table('permissions')->where('name', 'sales-index')->first();
    $index_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $index_permission->id],
        ['role_id', $role->id]
    ])->first();

    $gift_card_permission = DB::table('permissions')->where('name', 'gift_card')->first();
    $gift_card_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $gift_card_permission->id],
        ['role_id', $role->id]
    ])->first();

    $coupon_permission = DB::table('permissions')->where('name', 'coupon')->first();
    $coupon_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $coupon_permission->id],
        ['role_id', $role->id]
    ])->first();
                                                                                                      ?>

                    <li><a href="#sale" aria-expanded="false" data-toggle="collapse"> <i
                                class="dripicons-cart"></i><span>Sale</span></a>
                        <ul id="sale" class="collapse list-unstyled ">
                            @if($index_permission_active)
                                                    <li id="sale-list-menu"><a href="{{route('sales.index')}}">Sale List</a></li>
                                                    <?php
                                $add_permission = DB::table('permissions')->where('name', 'sales-add')->first();
                                $add_permission_active = DB::table('role_has_permissions')->where([
                                    ['permission_id', $add_permission->id],
                                    ['role_id', $role->id]
                                ])->first();
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      ?>
                                                    @if($add_permission_active)
                                                        <li><a href="{{route('sale.pos')}}">POS</a></li>
                                                        <li id="sale-create-menu"><a href="{{route('sales.create')}}">Add Sale</a>
                                                        </li>
                                                        <li id="sale-import-menu"><a href="{{url('sales/sale_by_csv')}}">Import Sale By CSV</a></li>
                                                    @endif
                            @endif
                            @if($gift_card_permission_active)
                                <li id="gift-card-menu"><a href="{{route('gift_cards.index')}}">Gift Card List</a> </li>
                            @endif
                            @if($coupon_permission_active)
                                <li id="coupon-menu"><a href="{{route('coupons.index')}}">Coupon List</a>
                                </li>
                            @endif
                            <li id="delivery-menu"><a href="{{route('delivery.index')}}">Delivery List</a>
                            </li>
                        </ul>
                    </li>
                    <?php
    $index_permission = DB::table('permissions')->where('name', 'expenses-index')->first();
    $index_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $index_permission->id],
        ['role_id', $role->id]
    ])->first();
                                                                                                      ?>
                    @if($index_permission_active)
                                    <li><a href="#expense" aria-expanded="false" data-toggle="collapse"> <i
                                                class="dripicons-wallet"></i><span>Expense</span></a>
                                        <ul id="expense" class="collapse list-unstyled ">
                                            <li id="exp-cat-menu"><a href="{{route('expense_categories.index')}}">Expense Category</a></li>
                                            <li id="exp-list-menu"><a href="{{route('expenses.index')}}">Expense List</a>
                                            </li>
                                            <?php
                        $add_permission = DB::table('permissions')->where('name', 'expenses-add')->first();
                        $add_permission_active = DB::table('role_has_permissions')->where([
                            ['permission_id', $add_permission->id],
                            ['role_id', $role->id]
                        ])->first();
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              ?>
                                            @if($add_permission_active)
                                                <li><a id="add-expense" href=""> Add Expense</a></li>
                                            @endif
                                        </ul>
                                    </li>
                    @endif
                    <?php
    $index_permission = DB::table('permissions')->where('name', 'quotes-index')->first();
    $index_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $index_permission->id],
        ['role_id', $role->id]
    ])->first();
                                                                                                      ?>
                    @if($index_permission_active)
                                    <li><a href="#quotation" aria-expanded="false" data-toggle="collapse"> <i
                                                class="dripicons-document"></i><span>Quotation</span><span></a>
                                        <ul id="quotation" class="collapse list-unstyled ">
                                            <li id="quotation-list-menu"><a href="{{route('quotations.index')}}">Quotation List</a></li>
                                            <?php
                        $add_permission = DB::table('permissions')->where('name', 'quotes-add')->first();
                        $add_permission_active = DB::table('role_has_permissions')->where([
                            ['permission_id', $add_permission->id],
                            ['role_id', $role->id]
                        ])->first();
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              ?>
                                            @if($add_permission_active)
                                                <li id="quotation-create-menu"><a href="{{route('quotations.create')}}">Add Quotation</a></li>
                                            @endif
                                        </ul>
                                    </li>
                    @endif
                    <?php
    $index_permission = DB::table('permissions')->where('name', 'transfers-index')->first();
    $index_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $index_permission->id],
        ['role_id', $role->id]
    ])->first();
                                                                                                      ?>
                    @if($index_permission_active)
                                    <li><a href="#transfer" aria-expanded="false" data-toggle="collapse"> <i
                                                class="dripicons-export"></i><span>Transfer</span></a>
                                        <ul id="transfer" class="collapse list-unstyled ">
                                            <li id="transfer-list-menu"><a href="{{route('transfers.index')}}">Transfer List</a></li>
                                            <?php
                        $add_permission = DB::table('permissions')->where('name', 'transfers-add')->first();
                        $add_permission_active = DB::table('role_has_permissions')->where([
                            ['permission_id', $add_permission->id],
                            ['role_id', $role->id]
                        ])->first();
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              ?>
                                            @if($add_permission_active)
                                                <li id="transfer-create-menu"><a href="{{route('transfers.create')}}">Add Transfer</a></li>
                                                <li id="transfer-import-menu"><a href="{{url('transfers/transfer_by_csv')}}">Import Transfer By
                                                        CSV</a>
                                                </li>
                                            @endif
                                        </ul>
                                    </li>
                    @endif

                    <li><a href="#return" aria-expanded="false" data-toggle="collapse"> <i
                                class="dripicons-return"></i><span>return</span></a>
                        <ul id="return" class="collapse list-unstyled ">
                            <?php
    $index_permission = DB::table('permissions')->where('name', 'returns-index')->first();
    $index_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $index_permission->id],
        ['role_id', $role->id]
    ])->first();
                                                                                                          ?>
                            @if($index_permission_active)
                                <li id="sale-return-menu"><a href="{{route('return-sale.index')}}">Sale</a>
                                </li>
                            @endif
                            <?php
    $index_permission = DB::table('permissions')->where('name', 'purchase-return-index')->first();
    $index_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $index_permission->id],
        ['role_id', $role->id]
    ])->first();
                                                                                                          ?>
                            @if($index_permission_active)
                                <li id="purchase-return-menu"><a href="{{route('return-purchase.index')}}">Purchase</a></li>
                            @endif
                        </ul>
                    </li>
                    <?php
    $index_permission = DB::table('permissions')->where('name', 'account-index')->first();
    $index_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $index_permission->id],
        ['role_id', $role->id]
    ])->first();

    $money_transfer_permission = DB::table('permissions')->where('name', 'money-transfer')->first();
    $money_transfer_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $money_transfer_permission->id],
        ['role_id', $role->id]
    ])->first();

    $balance_sheet_permission = DB::table('permissions')->where('name', 'balance-sheet')->first();
    $balance_sheet_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $balance_sheet_permission->id],
        ['role_id', $role->id]
    ])->first();

    $account_statement_permission = DB::table('permissions')->where('name', 'account-statement')->first();
    $account_statement_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $account_statement_permission->id],
        ['role_id', $role->id]
    ])->first();

                                                                                                      ?>
                    @if($index_permission_active || $balance_sheet_permission_active || $account_statement_permission_active)
                        <li class=""><a href="#account" aria-expanded="false" data-toggle="collapse"> <i
                                    class="dripicons-briefcase"></i><span>Accounting</span></a>
                            <ul id="account" class="collapse list-unstyled ">
                                @if($index_permission_active)
                                    <li id="account-list-menu"><a href="{{route('accounts.index')}}">Account List</a></li>
                                    <li><a id="add-account" href="">Add Account</a></li>
                                @endif
                                @if($money_transfer_permission_active)
                                    <li id="money-transfer-menu"><a href="{{route('money-transfers.index')}}">Money Transfer</a>
                                    </li>
                                @endif
                                @if($balance_sheet_permission_active)
                                    <li id="balance-sheet-menu"><a href="{{route('accounts.balancesheet')}}">Balance Sheet</a></li>
                                @endif
                                @if($account_statement_permission_active)
                                    <li id="account-statement-menu"><a id="account-statement" href="">Account Statement</a></li>
                                @endif
                            </ul>
                        </li>
                    @endif
                    <?php
    $department = DB::table('permissions')->where('name', 'department')->first();
    $department_active = DB::table('role_has_permissions')->where([
        ['permission_id', $department->id],
        ['role_id', $role->id]
    ])->first();
    $index_employee = DB::table('permissions')->where('name', 'employees-index')->first();
    $index_employee_active = DB::table('role_has_permissions')->where([
        ['permission_id', $index_employee->id],
        ['role_id', $role->id]
    ])->first();
    $attendance = DB::table('permissions')->where('name', 'attendance')->first();
    $attendance_active = DB::table('role_has_permissions')->where([
        ['permission_id', $attendance->id],
        ['role_id', $role->id]
    ])->first();
    $payroll = DB::table('permissions')->where('name', 'payroll')->first();
    $payroll_active = DB::table('role_has_permissions')->where([
        ['permission_id', $payroll->id],
        ['role_id', $role->id]
    ])->first();
                                                                                                      ?>

                    <li class=""><a href="#hrm" aria-expanded="false" data-toggle="collapse"> <i
                                class="dripicons-user-group"></i><span>HRM</span></a>
                        <ul id="hrm" class="collapse list-unstyled ">
                            @if($department_active)
                                <li id="dept-menu"><a href="{{route('departments.index')}}">Department</a>
                                </li>
                            @endif
                            @if($index_employee_active)
                                <li id="employee-menu"><a href="{{route('employees.index')}}">Employee</a>
                                </li>
                            @endif
                            @if($attendance_active)
                                <li id="attendance-menu"><a href="{{route('attendance.index')}}">Attendance</a></li>
                            @endif
                            @if($payroll_active)
                                <li id="payroll-menu"><a href="{{route('payroll.index')}}">Payroll</a></li>
                            @endif
                            <li id="holiday-menu"><a href="{{route('holidays.index')}}">Holiday</a></li>
                        </ul>
                    </li>

                    <li><a href="#people" aria-expanded="false" data-toggle="collapse"> <i
                                class="dripicons-user"></i><span>People</span></a>
                        <ul id="people" class="collapse list-unstyled ">
                            <?php $index_permission_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'users-index'],
            ['role_id', $role->id]
        ])->first();
                                                                                                          ?>
                            @if($index_permission_active)
                                                <li id="user-list-menu"><a href="{{route('user.index')}}">User List</a></li>
                                                <?php    $add_permission_active = DB::table('permissions')
                                ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
                                ->where([
                                    ['permissions.name', 'users-add'],
                                    ['role_id', $role->id]
                                ])->first();
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          ?>
                                                @if($add_permission_active)
                                                    <li id="user-create-menu"><a href="{{route('user.create')}}">Add User</a></li>
                                                @endif
                            @endif
                            <?php
    $index_permission = DB::table('permissions')->where('name', 'customers-index')->first();
    $index_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $index_permission->id],
        ['role_id', $role->id]
    ])->first();
                                                                                                          ?>
                            @if($index_permission_active)
                                                    <li id="customer-list-menu"><a href="{{route('customer.index')}}">Customer List</a></li>
                                                    <?php
                                $add_permission = DB::table('permissions')->where('name', 'customers-add')->first();
                                $add_permission_active = DB::table('role_has_permissions')->where([
                                    ['permission_id', $add_permission->id],
                                    ['role_id', $role->id]
                                ])->first();
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      ?>
                                                    @if($add_permission_active)
                                                        <li id="customer-create-menu"><a href="{{route('customer.create')}}">Add Customer</a></li>
                                                    @endif
                            @endif
                            <?php
    $index_permission = DB::table('permissions')->where('name', 'billers-index')->first();
    $index_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $index_permission->id],
        ['role_id', $role->id]
    ])->first();
                                                                                                          ?>
                            @if($index_permission_active)
                                                    <li id="biller-list-menu"><a href="{{route('biller.index')}}">Biller List</a>
                                                    </li>
                                                    <?php
                                $add_permission = DB::table('permissions')->where('name', 'billers-add')->first();
                                $add_permission_active = DB::table('role_has_permissions')->where([
                                    ['permission_id', $add_permission->id],
                                    ['role_id', $role->id]
                                ])->first();
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      ?>
                                                    @if($add_permission_active)
                                                        <li id="biller-create-menu"><a href="{{route('biller.create')}}">Add Biller</a></li>
                                                    @endif
                            @endif
                            <?php
    $index_permission = DB::table('permissions')->where('name', 'suppliers-index')->first();
    $index_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $index_permission->id],
        ['role_id', $role->id]
    ])->first();
                                                                                                          ?>
                            @if($index_permission_active)
                                                    <li id="supplier-list-menu"><a href="{{route('supplier.index')}}">Supplier List</a></li>
                                                    <?php
                                $add_permission = DB::table('permissions')->where('name', 'suppliers-add')->first();
                                $add_permission_active = DB::table('role_has_permissions')->where([
                                    ['permission_id', $add_permission->id],
                                    ['role_id', $role->id]
                                ])->first();
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      ?>
                                                    @if($add_permission_active)
                                                        <li id="supplier-create-menu"><a href="{{route('supplier.create')}}">Add Supplier</a></li>
                                                    @endif
                            @endif
                        </ul>
                    </li>
                    <li><a href="#report" aria-expanded="false" data-toggle="collapse"> <i
                                class="dripicons-document-remove"></i><span>Reports</span></a>
                        <?php
    $profit_loss_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'profit-loss'],
            ['role_id', $role->id]
        ])->first();
    $best_seller_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'best-seller'],
            ['role_id', $role->id]
        ])->first();
    $warehouse_report_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'warehouse-report'],
            ['role_id', $role->id]
        ])->first();
    $warehouse_stock_report_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'warehouse-stock-report'],
            ['role_id', $role->id]
        ])->first();
    $product_report_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'product-report'],
            ['role_id', $role->id]
        ])->first();
    $daily_sale_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'daily-sale'],
            ['role_id', $role->id]
        ])->first();
    $monthly_sale_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'monthly-sale'],
            ['role_id', $role->id]
        ])->first();
    $daily_purchase_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'daily-purchase'],
            ['role_id', $role->id]
        ])->first();
    $monthly_purchase_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'monthly-purchase'],
            ['role_id', $role->id]
        ])->first();
    $purchase_report_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'purchase-report'],
            ['role_id', $role->id]
        ])->first();
    $sale_report_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'sale-report'],
            ['role_id', $role->id]
        ])->first();
    $payment_report_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'payment-report'],
            ['role_id', $role->id]
        ])->first();
    $product_qty_alert_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'product-qty-alert'],
            ['role_id', $role->id]
        ])->first();
    $user_report_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'user-report'],
            ['role_id', $role->id]
        ])->first();

    $customer_report_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'customer-report'],
            ['role_id', $role->id]
        ])->first();
    $supplier_report_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'supplier-report'],
            ['role_id', $role->id]
        ])->first();
    $due_report_active = DB::table('permissions')
        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
        ->where([
            ['permissions.name', 'due-report'],
            ['role_id', $role->id]
        ])->first();
                                                                                                        ?>
                        <ul id="report" class="collapse list-unstyled ">
                            @if($profit_loss_active)
                                <li id="profit-loss-report-menu">
                                    {!! Form::open(['route' => 'report.profitLoss', 'method' => 'post', 'id' => 'profitLoss-report-form']) !!}
                                    <input type="hidden" name="start_date" value="{{date('Y-m') . '-' . '01'}}" />
                                    <input type="hidden" name="end_date" value="{{date('Y-m-d')}}" />
                                    <a id="profitLoss-link" href="">Summary Report</a>
                                    {!! Form::close() !!}
                                </li>
                            @endif
                            @if($best_seller_active)
                                <li id="best-seller-report-menu">
                                    <a href="{{url('report/best_seller')}}">Best Seller</a>
                                </li>
                            @endif
                            @if($product_report_active)
                                <li id="product-report-menu">
                                    {!! Form::open(['route' => 'report.product', 'method' => 'get', 'id' => 'product-report-form']) !!}
                                    <input type="hidden" name="start_date" value="{{date('Y-m') . '-' . '01'}}" />
                                    <input type="hidden" name="end_date" value="{{date('Y-m-d')}}" />
                                    <input type="hidden" name="warehouse_id" value="0" />
                                    <a id="report-link" href="">Product Report</a>
                                    {!! Form::close() !!}
                                </li>
                            @endif
                            @if($daily_sale_active)
                                <li id="daily-sale-report-menu">
                                    <a href="{{url('report/daily_sale/' . date('Y') . '/' . date('m'))}}">Daily Sale</a>
                                </li>
                            @endif
                            @if($monthly_sale_active)
                                <li id="monthly-sale-report-menu">
                                    <a href="{{url('report/monthly_sale/' . date('Y'))}}">Monthly Sale</a>
                                </li>
                            @endif
                            @if($daily_purchase_active)
                                <li id="daily-purchase-report-menu">
                                    <a href="{{url('report/daily_purchase/' . date('Y') . '/' . date('m'))}}">Daily Purchase</a>
                                </li>
                            @endif
                            @if($monthly_purchase_active)
                                <li id="monthly-purchase-report-menu">
                                    <a href="{{url('report/monthly_purchase/' . date('Y'))}}">Monthly Purchase</a>
                                </li>
                            @endif
                            @if($sale_report_active)
                                <li id="sale-report-menu">
                                    {!! Form::open(['route' => 'report.sale', 'method' => 'post', 'id' => 'sale-report-form']) !!}
                                    <input type="hidden" name="start_date" value="{{date('Y-m') . '-' . '01'}}" />
                                    <input type="hidden" name="end_date" value="{{date('Y-m-d')}}" />
                                    <input type="hidden" name="warehouse_id" value="0" />
                                    <a id="sale-report-link" href="">Sale Report</a>
                                    {!! Form::close() !!}
                                </li>
                            @endif
                            @if($payment_report_active)
                                <li id="payment-report-menu">
                                    {!! Form::open(['route' => 'report.paymentByDate', 'method' => 'post', 'id' => 'payment-report-form']) !!}
                                    <input type="hidden" name="start_date" value="{{date('Y-m') . '-' . '01'}}" />
                                    <input type="hidden" name="end_date" value="{{date('Y-m-d')}}" />
                                    <a id="payment-report-link" href="">Payment Report</a>
                                    {!! Form::close() !!}
                                </li>
                            @endif
                            @if($purchase_report_active)
                                <li id="purchase-report-menu">
                                    {!! Form::open(['route' => 'report.purchase', 'method' => 'post', 'id' => 'purchase-report-form']) !!}
                                    <input type="hidden" name="start_date" value="{{date('Y-m') . '-' . '01'}}" />
                                    <input type="hidden" name="end_date" value="{{date('Y-m-d')}}" />
                                    <input type="hidden" name="warehouse_id" value="0" />
                                    <a id="purchase-report-link" href="">Purchase Report</a>
                                    {!! Form::close() !!}
                                </li>
                            @endif
                            @if($warehouse_report_active)
                                <li id="warehouse-report-menu">
                                    <a id="warehouse-report-link" href="">Warehouse Report</a>
                                </li>
                            @endif
                            @if($warehouse_stock_report_active)
                                <li id="warehouse-stock-report-menu">
                                    <a href="{{route('report.warehouseStock')}}">Warehouse Stock Chart</a>
                                </li>
                            @endif
                            @if($product_qty_alert_active)
                                <li id="qtyAlert-report-menu">
                                    <a href="{{route('report.qtyAlert')}}">Product Quantity Alert</a>
                                </li>
                            @endif
                            @if($user_report_active)
                                <li id="user-report-menu">
                                    <a id="user-report-link" href="">User Report</a>
                                </li>
                            @endif
                            @if($customer_report_active)
                                <li id="customer-report-menu">
                                    <a id="customer-report-link" href="">Customer Report</a>
                                </li>
                            @endif
                            @if($supplier_report_active)
                                <li id="supplier-report-menu">
                                    <a id="supplier-report-link" href="">Supplier Report</a>
                                </li>
                            @endif
                            @if($due_report_active)
                                <li id="due-report-menu">
                                    {!! Form::open(['route' => 'report.dueByDate', 'method' => 'post', 'id' => 'due-report-form']) !!}
                                    <input type="hidden" name="start_date" value="{{date('Y-m') . '-' . '01'}}" />
                                    <input type="hidden" name="end_date" value="{{date('Y-m-d')}}" />
                                    <a id="due-report-link" href="">Due Report</a>
                                    {!! Form::close() !!}
                                </li>
                            @endif
                        </ul>
                    </li>
                    <li><a href="#setting" aria-expanded="false" data-toggle="collapse"> <i
                                class="dripicons-gear"></i><span>settings</span></a>
                        <ul id="setting" class="collapse list-unstyled ">
                            <?php

    $warehouse_permission = DB::table('permissions')->where('name', 'warehouse')->first();
    $warehouse_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $warehouse_permission->id],
        ['role_id', $role->id]
    ])->first();

    $customer_group_permission = DB::table('permissions')->where('name', 'customer_group')->first();
    $customer_group_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $customer_group_permission->id],
        ['role_id', $role->id]
    ])->first();

    $brand_permission = DB::table('permissions')->where('name', 'brand')->first();
    $brand_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $brand_permission->id],
        ['role_id', $role->id]
    ])->first();

    $unit_permission = DB::table('permissions')->where('name', 'unit')->first();
    $unit_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $unit_permission->id],
        ['role_id', $role->id]
    ])->first();

    $tax_permission = DB::table('permissions')->where('name', 'tax')->first();
    $tax_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $tax_permission->id],
        ['role_id', $role->id]
    ])->first();

    $general_setting_permission = DB::table('permissions')->where('name', 'general_setting')->first();
    $general_setting_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $general_setting_permission->id],
        ['role_id', $role->id]
    ])->first();

    $mail_setting_permission = DB::table('permissions')->where('name', 'mail_setting')->first();
    $mail_setting_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $mail_setting_permission->id],
        ['role_id', $role->id]
    ])->first();

    $sms_setting_permission = DB::table('permissions')->where('name', 'sms_setting')->first();
    $sms_setting_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $sms_setting_permission->id],
        ['role_id', $role->id]
    ])->first();

    $create_sms_permission = DB::table('permissions')->where('name', 'create_sms')->first();
    $create_sms_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $create_sms_permission->id],
        ['role_id', $role->id]
    ])->first();

    $pos_setting_permission = DB::table('permissions')->where('name', 'pos_setting')->first();
    $pos_setting_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $pos_setting_permission->id],
        ['role_id', $role->id]
    ])->first();

    $hrm_setting_permission = DB::table('permissions')->where('name', 'hrm_setting')->first();
    $hrm_setting_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $hrm_setting_permission->id],
        ['role_id', $role->id]
    ])->first();

    $reward_point_setting_permission = DB::table('permissions')->where('name', 'reward_point_setting')->first();
    $reward_point_setting_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $reward_point_setting_permission->id],
        ['role_id', $role->id]
    ])->first();
                                                                                                          ?>
                            @if($role->id <= 2)
                                <li id="role-menu"><a href="{{route('role.index')}}">Role Permission</a></li>
                            @endif
                            @if($warehouse_permission_active)
                                <li id="warehouse-menu"><a href="{{route('warehouse.index')}}">Warehouse</a>
                                </li>
                            @endif
                            @if($customer_group_permission_active)
                                <li id="customer-group-menu"><a href="{{route('customer_group.index')}}">Customer Group</a></li>
                            @endif
                            @if($brand_permission_active)
                                <li id="brand-menu"><a href="{{route('brand.index')}}">Brand</a></li>
                            @endif
                            @if($unit_permission_active)
                                <li id="unit-menu"><a href="{{route('unit.index')}}">Unit</a></li>
                            @endif
                            @if($tax_permission_active)
                                <li id="tax-menu"><a href="{{route('tax.index')}}">Tax</a></li>
                            @endif
                            <li id="user-menu"><a href="{{route('user.profile', ['id' => Auth::id()])}}">User Profile</a>
                            </li>
                            @if($create_sms_permission_active)
                                <li id="create-sms-menu"><a href="{{route('setting.createSms')}}">Create SMS</a></li>
                            @endif
                            @if($general_setting_permission_active)
                                <li id="general-setting-menu"><a href="{{route('setting.general')}}">General Setting</a></li>
                            @endif
                            @if($mail_setting_permission_active)
                                <li id="mail-setting-menu"><a href="{{route('setting.mail')}}">Mail Setting</a></li>
                            @endif
                            @if($reward_point_setting_permission_active)
                                <li id="reward-point-setting-menu"><a href="{{route('setting.rewardPoint')}}">Reward Point
                                        Setting</a></li>
                            @endif
                            @if($sms_setting_permission_active)
                                <li id="sms-setting-menu"><a href="{{route('setting.sms')}}">SMS Setting</a>
                                </li>
                            @endif
                            @if($pos_setting_permission_active)
                                <li id="pos-setting-menu"><a href="{{route('setting.pos')}}">POS settings</a>
                                </li>
                            @endif
                            @if($hrm_setting_permission_active)
                                <li id="hrm-setting-menu"><a href="{{route('setting.hrm')}}"> HRM Setting</a>
                                </li>
                            @endif
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
    <section class="forms pos-section">
        <div class="container-fluid">
            <div class="row">
                <audio id="mysoundclip1" preload="auto">
                    <source src="{{url('beep/beep-timber.mp3')}}">
                    </source>
                </audio>
                <audio id="mysoundclip2" preload="auto">
                    <source src="{{url('beep/beep-07.mp3')}}">
                    </source>
                </audio>
                <div class="col-md-6">
                    {!! Form::open(['route' => 'sales.store', 'method' => 'post', 'files' => true, 'class' => 'payment-form']) !!}
                    <div class="card shadow-sm border-0 rounded-lg">
                        <div class="card-body" style="padding-bottom: 0">
                            @php
                                if ($lims_pos_setting_data)
                                    $keybord_active = $lims_pos_setting_data->keybord_active;
                                else
                                    $keybord_active = 0;

                                $customer_active = DB::table('permissions')
                                    ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
                                    ->where([
                                        ['permissions.name', 'customers-add'],
                                        ['role_id', \Auth::user()->role_id]
                                    ])->first();
                            @endphp
                            <div class="row">
                                <div class="col-md-12">
                                    <div class="row">
                                        <div class="col-md-4">
                                            <div class="form-group">
                                                <input type="text" id="reference-no" name="reference_no"
                                                    class="form-control" placeholder="Type reference number"
                                                    onkeyup='saveValue(this);' />
                                            </div>
                                            @if($errors->has('reference_no'))
                                                <span>
                                                    <strong>{{ $errors->first('reference_no') }}</strong>
                                                </span>
                                            @endif
                                        </div>
                                        <div class="col-md-3">
                                            <div class="form-group">
                                                @if($lims_pos_setting_data)
                                                    <input type="hidden" name="warehouse_id_hidden"
                                                        value="{{$lims_pos_setting_data->warehouse_id}}">
                                                @endif
                                                <select required id="warehouse_id" name="warehouse_id"
                                                    class="selectpicker form-control" data-live-search="true"
                                                    data-live-search-style="begins" title="Select warehouse...">
                                                    @foreach($lims_warehouse_list as $warehouse)
                                                        <option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
                                                    @endforeach
                                                </select>
                                            </div>
                                        </div>
                                        <div class="col-md-3">
                                            <div class="form-group">
                                                @if($lims_pos_setting_data)
                                                    <input type="hidden" name="biller_id_hidden"
                                                        value="{{$lims_pos_setting_data->biller_id}}">
                                                @endif
                                                <select required id="biller_id" name="biller_id"
                                                    class="selectpicker form-control" data-live-search="true"
                                                    data-live-search-style="begins" title="Select Biller...">
                                                    @foreach($lims_biller_list as $biller)
                                                        <option value="{{$biller->id}}">
                                                            {{$biller->name . ' (' . $biller->company_name . ')'}}
                                                        </option>
                                                    @endforeach
                                                </select>
                                            </div>
                                        </div>
                                        <div class="col-md-3">
                                            <div class="form-group">
                                                @if($lims_pos_setting_data)
                                                    <input type="hidden" name="customer_id_hidden"
                                                        value="{{$lims_pos_setting_data->customer_id}}">
                                                @endif
                                                <div class="input-group pos">
                                                    @if($customer_active)
                                                                                                    <select required name="customer_id" id="customer_id"
                                                                                                        class="selectpicker form-control" data-live-search="true"
                                                                                                        data-live-search-style="contains" title="Select customer..."
                                                                                                        style="width: 100px">
                                                                                                        <?php
                                                        $deposit = [];
                                                        $points = [];
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 ?>
                                                                                                        @foreach($lims_customer_list as $customer)
                                                                                                            @php
                                                                                                                $deposit[$customer->id] = $customer->deposit - $customer->expense;

                                                                                                                $points[$customer->id] = $customer->points;
                                                                                                            @endphp
                                                                                                            <option value="{{$customer->id}}">
                                                                                                                {{$customer->name . ' (' . $customer->phone_number . ') (' . $customer->city . ')'}}
                                                                                                            </option>
                                                                                                        @endforeach
                                                                                                    </select>
                                                                                                    <button type="button" class="btn btn-default btn-sm" data-toggle="modal"
                                                                                                        data-target="#addCustomer"><i class="dripicons-plus"></i></button>
                                                    @else
                                                                                                    <?php
                                                        $deposit = [];
                                                        $points = [];
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 ?>
                                                                                                    <select required name="customer_id" id="customer_id"
                                                                                                        class="selectpicker form-control" data-live-search="true"
                                                                                                        data-live-search-style="contains" title="Select customer...">
                                                                                                        @foreach($lims_customer_list as $customer)
                                                                                                            @php
                                                                                                                $deposit[$customer->id] = $customer->deposit - $customer->expense;

                                                                                                                $points[$customer->id] = $customer->points;
                                                                                                            @endphp
                                                                                                            <option value="{{$customer->id}}">
                                                                                                                {{$customer->name . ' (' . $customer->phone_number . ') (' . $customer->city . ')'}}
                                                                                                            </option>
                                                                                                        @endforeach
                                                                                                    </select>
                                                    @endif
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <input type="text" name="bill_date" class="form-control date"
                                                    value="{{date('Y-m-d')}}" placeholder="Select Bill Date" />
                                            </div>
                                        </div>
                                        <div class="col-md-12">
                                            <div class="search-box form-group">
                                                <div class="input-group">
                                                    <input type="text" name="product_code_name" id="lims_productcodeSearch"
                                                        placeholder="Scan/Search product by name/code"
                                                        class="form-control" />
                                                    <div class="input-group-append">
                                                        <button type="button" class="btn btn-info" id="camera-scan-btn"
                                                            title="Scan Camera">
                                                            <i class="fa fa-camera"></i>
                                                        </button>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <div class="table-responsive transaction-list">
                                            <table id="myTable"
                                                class="table table-hover table-striped order-list table-fixed">
                                                <thead>
                                                    <tr>
                                                        <th class="col-sm-3">product</th>
                                                        <!--th class="col-sm-2">Batch No</th-->
                                                        <th class="col-sm-2">Price</th>
                                                        <th class="col-sm-3">Quantity</th>
                                                        <th class="col-sm-3">Subtotal</th>
                                                    </tr>
                                                </thead>
                                                <tbody id="tbody-id">
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                    <div class="row" style="display: none;">
                                        <div class="col-md-2">
                                            <div class="form-group">
                                                <input type="hidden" name="total_qty" />
                                            </div>
                                        </div>
                                        <div class="col-md-2">
                                            <div class="form-group">
                                                <input type="hidden" name="total_discount" value="0.00" />
                                            </div>
                                        </div>
                                        <div class="col-md-2">
                                            <div class="form-group">
                                                <input type="hidden" name="total_tax" value="0.00" />
                                            </div>
                                        </div>
                                        <div class="col-md-2">
                                            <div class="form-group">
                                                <input type="hidden" name="total_price" />
                                            </div>
                                        </div>
                                        <div class="col-md-2">
                                            <div class="form-group">
                                                <input type="hidden" name="item" />
                                                <input type="hidden" name="order_tax" />
                                            </div>
                                        </div>
                                        <div class="col-md-2">
                                            <div class="form-group">
                                                <input type="hidden" name="grand_total" />
                                                <input type="hidden" name="used_points" />
                                                <input type="hidden" name="coupon_discount" />
                                                <input type="hidden" name="sale_status" value="1" />
                                                <input type="hidden" name="coupon_active">
                                                <input type="hidden" name="coupon_id">
                                                <input type="hidden" name="coupon_discount" />

                                                <input type="hidden" name="pos" value="1" />
                                                <input type="hidden" name="draft" value="0" />
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-12 totals" style="border-top: 2px solid #e4e6fc; padding-top: 10px;">
                                        <div class="row">
                                            <div class="col-sm-4">
                                                <span class="totals-title">Items</span><span id="item">0</span>
                                            </div>
                                            <div class="col-sm-4">
                                                <span class="totals-title">Total</span><span id="subtotal">0.00</span>
                                            </div>
                                            <div class="col-sm-4">
                                                <span class="totals-title">Discount <button type="button"
                                                        class="btn btn-link btn-sm" data-toggle="modal"
                                                        data-target="#order-discount-modal"> <i
                                                            class="dripicons-document-edit"></i></button></span><span
                                                    id="discount">0.00</span>
                                            </div>
                                            <div class="col-sm-4">
                                                <span class="totals-title">Coupon <button type="button"
                                                        class="btn btn-link btn-sm" data-toggle="modal"
                                                        data-target="#coupon-modal"><i
                                                            class="dripicons-document-edit"></i></button></span><span
                                                    id="coupon-text">0.00</span>
                                            </div>
                                            <div class="col-sm-4">
                                                <span class="totals-title">Tax <button type="button"
                                                        class="btn btn-link btn-sm" data-toggle="modal"
                                                        data-target="#order-tax"><i
                                                            class="dripicons-document-edit"></i></button></span><span
                                                    id="tax">0.00</span>
                                            </div>
                                            <div class="col-sm-4">
                                                <span class="totals-title">Shipping <button type="button"
                                                        class="btn btn-link btn-sm" data-toggle="modal"
                                                        data-target="#shipping-cost-modal"><i
                                                            class="dripicons-document-edit"></i></button></span><span
                                                    id="shipping-cost">0.00</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="payment-amount">
                            <div class="form-group mb-0">
                                <div class="input-group">
                                    <div class="input-group-prepend">
                                        <span class="input-group-text" style="background-color: #6777ef; color: white;">Total Adjustment</span>
                                    </div>
                                    <input type="number" id="total_adjustment_val" class="form-control" placeholder="Enter New Total" step="any">
                                    <div class="input-group-append">
                                        <button type="button" id="reset_to_mrp" class="btn btn-warning btn-sm" title="Reset all prices to MRP and remove discounts">Reset to MRP</button>
                                    </div>
                                </div>
                            </div>
                            <h2>grand total <span id="grand-total">0.00</span></h2>
                        </div>

                        <div class="payment-options">
                            <div class="column-5">
                                <button style="background: #0984e3" type="button" class="btn btn-custom payment-btn"
                                    data-toggle="modal" data-target="#add-payment" id="credit-card-btn"><i
                                        class="fa fa-credit-card"></i> Card</button>
                            </div>
                            <div class="column-5">
                                <button style="background: #00cec9" type="button" class="btn btn-custom payment-btn"
                                    data-toggle="modal" data-target="#add-payment" id="cash-btn"><i class="fa fa-money"></i>
                                    Cash</button>
                            </div>
                            <div class="column-5">
                                <button style="background-color: #06dda3" type="button" class="btn btn-custom payment-btn"
                                    data-toggle="modal" data-target="#add-payment" id="upi-btn"><i
                                        class="fa fa-calculator"></i>UPI</button>
                            </div>
                            <!--div class="column-5">
                                                                                                                        <button style="background-color: #213170" type="button" class="btn btn-custom payment-btn" data-toggle="modal" data-target="#add-payment" id="paypal-btn"><i class="fa fa-paypal"></i> PayPal</button>
                                                                                                                    </div-->
                            <div class="column-5">
                                <button style="background-color: #e28d02" type="button" class="btn btn-custom"
                                    id="draft-btn"><i class="dripicons-flag"></i> Draft</button>
                            </div>
                            <div class="column-5">
                                <button style="background-color: #fd7272" type="button" class="btn btn-custom payment-btn"
                                    data-toggle="modal" data-target="#add-payment" id="cheque-btn"><i
                                        class="fa fa-money"></i> Cheque</button>
                            </div>
                            <div class="column-5">
                                <button style="background-color: #5f27cd" type="button" class="btn btn-custom payment-btn"
                                    data-toggle="modal" data-target="#add-payment" id="gift-card-btn"><i
                                        class="fa fa-credit-card-alt"></i> Gift Card</button>
                            </div>
                            <div class="column-5">
                                <button style="background-color: #b33771" type="button" class="btn btn-custom payment-btn"
                                    data-toggle="modal" data-target="#add-payment" id="deposit-btn"><i
                                        class="fa fa-university"></i> Deposit</button>
                            </div>
                            @if($lims_reward_point_setting_data->is_active)
                                <div class="column-5">
                                    <button style="background-color: #319398" type="button" class="btn btn-custom payment-btn"
                                        data-toggle="modal" data-target="#add-payment" id="point-btn"><i
                                            class="dripicons-rocket"></i> Points</button>
                                </div>
                            @endif
                            <div class="column-5">
                                <button style="background-color: #d63031;" type="button" class="btn btn-custom"
                                    id="cancel-btn" onclick="return confirmCancel()"><i class="fa fa-close"></i>
                                    Cancel</button>
                            </div>
                            <div class="column-5">
                                <button style="background-color: #ffc107;" type="button" class="btn btn-custom"
                                    data-toggle="modal" data-target="#recentTransaction"><i class="dripicons-clock"></i>
                                    Recent transaction</button>
                            </div>
                        </div>
                    </div>
                <!-- payment modal -->
                <div id="add-payment" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
                    class="modal fade text-left">
                    <div role="document" class="modal-dialog">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h5 id="exampleModalLabel" class="modal-title">Finalize Sale</h5>
                                <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span
                                        aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                            </div>
                            <div class="modal-body">
                                <input type="hidden" id="default_account_id" value="{{ optional($lims_account_list->where('is_default', true)->first())->id ?? 0 }}">
                                <div class="row">
                                    <div class="col-md-12">
                                        <!-- Billing Summary Card -->
                                        <div class="billing-summary-card">
                                            <div class="row">
                                                <div class="col-md-3 summary-item">
                                                    <label><i class="dripicons-wallet"></i> Billing</label>
                                                    <input type="number" id="finalize_billing_amount" class="form-control" readonly>
                                                </div>
                                                <div class="col-md-3 summary-item">
                                                    <label><i class="dripicons-tag"></i> Discount</label>
                                                    <input type="number" id="finalize_discount" class="form-control" step="any">
                                                </div>
                                                <div class="col-md-3 summary-item">
                                                    <label><i class="dripicons-document-edit"></i> Tax</label>
                                                    <input type="number" id="finalize_tax" class="form-control" step="any">
                                                </div>
                                                <div class="col-md-3 summary-item summary-total text-center">
                                                    <label><i class="dripicons-checkmark"></i> Total Amount</label>
                                                    <input type="number" id="finalize_total_amount" class="form-control" step="any">
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Payment Status Strip -->
                                        <div class="payment-status-strip">
                                            <div class="col-md-4 px-0">
                                                <select name="payment_type" id="finalize_payment_type" class="form-control selectpicker" required>
                                                    <option value="Full">Full Payment</option>
                                                    <option value="Advance">Advance Payment</option>
                                                </select>
                                            </div>
                                            <div class="status-panel">
                                                <h5>Paid Index: <span id="payment_done_text" class="text-success">0.00</span></h5>
                                            </div>
                                            <div class="status-panel">
                                                <h5>Due Balance: <span id="finalize_due_amount_text" class="text-danger">0.00</span></h5>
                                                <input type="hidden" name="due_amount" id="finalize_due_amount_val" value="0">
                                            </div>
                                        </div>

                                        <div id="payment-section-container">
                                            <!-- Payment sections will be added here -->
                                        </div>

                                        <div class="row mt-3 mb-4" id="add-more-payment-container">
                                            <div class="col-md-12">
                                                <button type="button" id="add-more-payment-btn" class="btn btn-outline-info btn-block border-dashed" style="border-style: dashed; border-width: 2px;">
                                                    <i class="fa fa-plus-circle mr-2"></i> Add Multiple Payment Method
                                                </button>
                                            </div>
                                        </div>

                                        <div class="row mt-4">
                                            <div class="col-md-6 custom-field-group">
                                                <label><i class="dripicons-article mr-1"></i> Sale Note</label>
                                                <textarea rows="2" class="form-control" name="sale_note" placeholder="Internal sale details..."></textarea>
                                            </div>
                                            <div class="col-md-6 custom-field-group">
                                                <label><i class="dripicons-pin mr-1"></i> Stickering Details</label>
                                                <textarea rows="2" class="form-control" name="staff_note" placeholder="Logistics/Packaging notes..."></textarea>
                                            </div>
                                            <div class="col-md-6 custom-field-group">
                                                <label><i class="dripicons-paperclip mr-1"></i> Stickering Attachment (Multiple)</label>
                                                <input type="file" name="staff_document[]" class="form-control" multiple />
                                            </div>
                                            <div class="col-md-6 mt-3 custom-field-group">
                                                <label><i class="dripicons-paperclip mr-1"></i> Upload Evidence</label>
                                                <div class="custom-file">
                                                    <input type="file" name="document[]" id="document-input" class="form-control" multiple />
                                                </div>
                                                <div id="document-previews" class="mt-3" style="display: flex; flex-wrap: wrap; gap: 10px;"></div>
                                            </div>
                                            <div class="col-md-6 mt-3 custom-field-group">
                                                <label><i class="dripicons-calendar mr-1"></i> Promise/Delivery Date</label>
                                                <input type="text" name="delivery_date" id="delivery_date" class="form-control date" placeholder="Expected schedule..." readonly />
                                            </div>
                                            <div class="col-md-12 mt-4 form-group">
                                                <div class="custom-control custom-checkbox border p-2 rounded-lg bg-light d-inline-block px-4">
                                                    <input type="checkbox" name="is_qr" id="is_qr" value="1" checked class="custom-control-input">
                                                    <label class="custom-control-label font-weight-bold text-dark" for="is_qr">Display QR Payment Details on Invoice</label>
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <div class="finalize-footer">
                                            <button type="button" class="btn btn-light px-4 mr-3" data-dismiss="modal">Cancel</button>
                                            <button id="submit-btn" type="button" class="btn btn-primary shadow-lg"><i class="dripicons-checkmark mr-2"></i> Confirm Finalize</button>
                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>
                    </div>
                </div>
                <!-- order_discount modal -->
                <div id="order-discount-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
                    aria-hidden="true" class="modal fade text-left">
                    <div role="document" class="modal-dialog">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h5 class="modal-title">Order Discount (%)</h5>
                                <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span
                                        aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                            </div>
                            <div class="modal-body">
                                <div class="form-group">
                                    <label>Discount Percentage (%)</label>
                                    <input type="number" name="order_discount" class="form-control numkey" id="order-discount"
                                        onkeyup='saveValue(this);' step="any" min="0" max="100">
                                </div>
                                <button type="button" name="order_discount_btn" class="btn btn-primary"
                                    data-dismiss="modal">submit</button>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- coupon modal -->
                <div id="coupon-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
                    class="modal fade text-left">
                    <div role="document" class="modal-dialog">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h5 class="modal-title">Coupon Code</h5>
                                <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span
                                        aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                            </div>
                            <div class="modal-body">
                                <div class="form-group">
                                    <input type="text" id="coupon-code" class="form-control"
                                        placeholder="Type Coupon Code...">
                                </div>
                                <button type="button" class="btn btn-primary coupon-check"
                                    data-dismiss="modal">submit</button>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- order_tax modal -->
                <div id="order-tax" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
                    class="modal fade text-left">
                    <div role="document" class="modal-dialog">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h5 class="modal-title">Order Tax</h5>
                                <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span
                                        aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                            </div>
                            <div class="modal-body">
                                <div class="form-group">
                                    <input type="hidden" name="order_tax_rate">
                                    <select class="form-control" name="order_tax_rate_select" id="order-tax-rate-select">
                                        <option value="0">No Tax</option>
                                        @foreach($lims_tax_list as $tax)
                                            <option value="{{$tax->rate}}">{{$tax->name}}</option>
                                        @endforeach
                                    </select>
                                </div>
                                <button type="button" name="order_tax_btn" class="btn btn-primary"
                                    data-dismiss="modal">submit</button>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- shipping_cost modal -->
                <div id="shipping-cost-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
                    aria-hidden="true" class="modal fade text-left">
                    <div role="document" class="modal-dialog">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h5 class="modal-title">Shipping Cost</h5>
                                <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span
                                        aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                            </div>
                            <div class="modal-body">
                                <div class="form-group">
                                    <input type="text" name="shipping_cost" class="form-control numkey"
                                        id="shipping-cost-val" step="any" onkeyup='saveValue(this);'>
                                </div>
                                <button type="button" name="shipping_cost_btn" class="btn btn-primary"
                                    data-dismiss="modal">submit</button>
                            </div>
                        </div>
                    </div>
                </div>

                {!! Form::close() !!}
                </div>
                <!-- product list -->
                <div class="col-md-6">
                    <!-- navbar-->
                    <header class="header">
                        <nav class="navbar">
                            <div class="container-fluid">
                                <div class="navbar-holder d-flex align-items-center justify-content-between">
                                    <a id="toggle-btn" href="#" class="menu-btn"><i class="fa fa-bars"> </i></a>
                                    <div class="navbar-header">

                                        <ul class="nav-menu list-unstyled d-flex flex-md-row align-items-md-center">
                                            <li class="nav-item">
                                                <a id="btnFullscreen" data-toggle="tooltip" title="Full Screen"><i
                                                        class="dripicons-expand"></i></a>
                                            </li>
                                            <?php
    $general_setting_permission = DB::table('permissions')->where('name', 'general_setting')->first();
    $general_setting_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $general_setting_permission->id],
        ['role_id', Auth::user()->role_id]
    ])->first();

    $pos_setting_permission = DB::table('permissions')->where('name', 'pos_setting')->first();

    $pos_setting_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $pos_setting_permission->id],
        ['role_id', Auth::user()->role_id]
    ])->first();
                                                                                                                        ?>
                                            @if($pos_setting_permission_active)
                                                <li class="nav-item"><a class="dropdown-item" data-toggle="tooltip"
                                                        href="{{route('setting.pos')}}" title="POS Setting"><i
                                                            class="dripicons-gear"></i></a> </li>
                                            @endif
                                            <li class="nav-item">
                                                <a href="{{route('sales.printLastReciept')}}" data-toggle="tooltip"
                                                    title="Print Last Reciept"><i class="dripicons-print"></i></a>
                                            </li>
                                            <li class="nav-item">
                                                <a href="" id="register-details-btn" data-toggle="tooltip"
                                                    title="Cash Register Details"><i class="dripicons-briefcase"></i></a>
                                            </li>
                                            <?php
    $today_sale_permission = DB::table('permissions')->where('name', 'today_sale')->first();
    $today_sale_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $today_sale_permission->id],
        ['role_id', Auth::user()->role_id]
    ])->first();

    $today_profit_permission = DB::table('permissions')->where('name', 'today_profit')->first();
    $today_profit_permission_active = DB::table('role_has_permissions')->where([
        ['permission_id', $today_profit_permission->id],
        ['role_id', Auth::user()->role_id]
    ])->first();
                                                                                                                        ?>

                                            @if($today_sale_permission_active)
                                                <li class="nav-item">
                                                    <a href="" id="today-sale-btn" data-toggle="tooltip" title="Today Sale"><i
                                                            class="dripicons-shopping-bag"></i></a>
                                                </li>
                                            @endif
                                            @if($today_profit_permission_active)
                                                <li class="nav-item">
                                                    <a href="" id="today-profit-btn" data-toggle="tooltip"
                                                        title="Today Profit"><i class="dripicons-graph-line"></i></a>
                                                </li>
                                            @endif
                                            @if(($alert_product + count(\Auth::user()->unreadNotifications)) > 0)
                                                <li class="nav-item" id="notification-icon">
                                                    <a rel="nofollow" data-toggle="tooltip" title="{{__('Notifications')}}"
                                                        class="nav-link dropdown-item"><i class="dripicons-bell"></i><span
                                                            class="badge badge-danger notification-number">{{$alert_product + count(\Auth::user()->unreadNotifications)}}</span>
                                                        <span class="caret"></span>
                                                        <span class="sr-only">Toggle Dropdown</span>
                                                    </a>
                                                    <ul class="right-sidebar" user="menu">
                                                        <li class="notifications">
                                                            <a href="{{route('report.qtyAlert')}}"
                                                                class="btn btn-link">{{$alert_product}} product exceeds alert
                                                                quantity</a>
                                                        </li>
                                                        @foreach(\Auth::user()->unreadNotifications as $key => $notification)
                                                            <li class="notifications">
                                                                <a href="#"
                                                                    class="btn btn-link">{{ $notification->data['message'] }}</a>
                                                            </li>
                                                        @endforeach
                                                    </ul>
                                                </li>
                                            @endif
                                            <li class="nav-item">
                                                <a class="dropdown-item" data-toggle="tooltip" title="Help"
                                                    href="{{ url('read_me') }}" target="_blank"><i
                                                        class="dripicons-information"></i></a>
                                            </li>&nbsp;
                                            <li class="nav-item">
                                                <a rel="nofollow" data-target="#" href="#" data-toggle="dropdown"
                                                    aria-haspopup="true" aria-expanded="false"
                                                    class="nav-link dropdown-item"><i class="dripicons-user"></i>
                                                    <span>{{ucfirst(Auth::user()->name)}}</span> <i
                                                        class="fa fa-angle-down"></i>
                                                </a>
                                                <ul class="right-sidebar">
                                                    <li>
                                                        <a href="{{route('user.profile', ['id' => Auth::id()])}}"><i
                                                                class="dripicons-user"></i> profile</a>
                                                    </li>
                                                    @if($general_setting_permission_active)
                                                        <li>
                                                            <a href="{{route('setting.general')}}"><i
                                                                    class="dripicons-gear"></i> settings</a>
                                                        </li>
                                                    @endif
                                                    <li>
                                                        <a href="{{url('my-transactions/' . date('Y') . '/' . date('m'))}}"><i
                                                                class="dripicons-swap"></i>
                                                            My Transaction</a>
                                                    </li>
                                                    <li>
                                                        <a
                                                            href="{{url('holidays/my-holiday/' . date('Y') . '/' . date('m'))}}"><i
                                                                class="dripicons-vibrate"></i>
                                                            My Holiday</a>
                                                    </li>
                                                    <li>
                                                        <a href="{{ route('logout') }}"
                                                            onclick="event.preventDefault();
                                                                                                                                                     document.getElementById('logout-form').submit();"><i
                                                                class="dripicons-power"></i>
                                                            logout
                                                        </a>
                                                        <form id="logout-form" action="{{ route('logout') }}" method="POST"
                                                            style="display: none;">
                                                            @csrf
                                                        </form>
                                                    </li>
                                                </ul>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                        </nav>
                    </header>
                    <style>
                        /* Professional POS Modal Styles */
                        #add-payment .modal-dialog { max-width: 800px; }
                        #add-payment .modal-content { border: none; border-radius: 15px; box-shadow: 0 15px 35px rgba(0,0,0,0.2); overflow: hidden; }
                        #add-payment .modal-header { background: #7c5cc4; color: white; border: none; padding: 20px 25px; }
                        #add-payment .modal-title { font-weight: 700; letter-spacing: 0.5px; text-transform: uppercase; font-size: 1.1rem; }
                        #add-payment .close { color: white; opacity: 1; text-shadow: none; font-size: 1.2rem; }
                        
                        .billing-summary-card { background: #fdfdfd; border: 1px solid #edf2f7; border-radius: 12px; padding: 20px; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05); margin-bottom: 25px; }
                        .summary-item { text-align: center; border-right: 1px solid #edf2f7; padding: 0 10px; }
                        .summary-item:last-child { border-right: none; }
                        .summary-item label { display: block; font-size: 0.75rem; font-weight: 800; color: #718096; text-transform: uppercase; margin-bottom: 8px; }
                        .summary-item input { border: none; background: transparent; text-align: center; font-size: 1.25rem; font-weight: 700; color: #2d3748; padding: 0; }
                        .summary-total input { color: #7c5cc4; font-size: 1.5rem; }
                        
                        .payment-status-strip { background: #f7fafc; border-radius: 10px; padding: 15px 25px; display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; border-left: 5px solid #48bb78; }
                        .status-panel h5 { margin: 0; font-weight: 600; color: #4a5568; font-size: 1rem; }
                        .status-panel span { font-weight: 800; font-size: 1.2rem; margin-left: 10px; }
                        
                        .payment-card { background: white; border: 1px solid #e2e8f0; border-radius: 12px; padding: 20px; margin-bottom: 20px; position: relative; transition: all 0.2s; box-shadow: 0 2px 4px rgba(0,0,0,0.02); }
                        .payment-card:hover { border-color: #cbd5e0; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
                        .payment-card .card-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 15px; border-bottom: 1px solid #f7fafc; padding-bottom: 10px; }
                        .payment-card .card-header h6 { margin: 0; font-weight: 700; color: #2d3748; text-transform: uppercase; font-size: 0.85rem; }
                        
                        .finalize-footer { background: #f8fafc; padding: 20px 25px; border-top: 1px solid #edf2f7; margin: 0 -25px -25px -25px; display: flex; justify-content: flex-end; }
                        #submit-btn { background: #7c5cc4; border: none; border-radius: 8px; padding: 12px 40px; font-weight: 700; text-transform: uppercase; letter-spacing: 1px; transition: all 0.3s; box-shadow: 0 4px 6px rgba(124, 92, 196, 0.25); }
                        #submit-btn:hover { background: #6b4eb3; transform: translateY(-1px); box-shadow: 0 7px 14px rgba(124, 92, 196, 0.3); }
                        
                        .custom-field-group label { font-size: 0.8rem; font-weight: 700; color: #4a5568; margin-bottom: 6px; }
                        .custom-field-group .form-control { border-radius: 8px; border: 1px solid #e2e8f0; padding: 10px 15px; height: auto; font-weight: 500; }
                        .custom-field-group .form-control:focus { border-color: #7c5cc4; box-shadow: 0 0 0 3px rgba(124, 92, 196, 0.1); }
                        
                        #document-previews img { border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); transition: transform 0.2s; }
                        #document-previews img:hover { transform: scale(1.05); }

                        .payment-card {
                            border: 1px solid #e4e6fc;
                            border-radius: 5px;
                            padding: 15px;
                            margin-bottom: 15px;
                            background-color: #f9f9ff;
                        }
                        .payment-card h5 {
                            border-bottom: 1px solid #e4e6fc;
                            padding-bottom: 10px;
                            margin-bottom: 15px;
                            font-weight: 600;
                            color: #6777ef;
                        }
                        .dataTables_empty {
                            display: none !important;
                        }

                        .calc-static-container {
                            max-width: 100%;
                            height: 800px;
                            margin-bottom: 20px;
                        }

                        .calc-modal-content {
                            background-color: #2c3e50;
                            border-radius: 12px;
                            overflow: hidden;
                            border: none;
                            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
                            height: 100%;
                            display: flex;
                            flex-direction: column;
                        }

                        .calc-header {
                            background-color: #2c3e50;
                            border-bottom: 2px solid #34495e;
                            padding: 15px 15px;
                            display: flex;
                            justify-content: center;
                            align-items: center;
                        }

                        .calc-title {
                            color: #ecf0f1;
                            font-weight: 700;
                            margin: 0;
                            font-size: 1.2rem;
                            letter-spacing: 1px;
                        }

                        .calc-display-container {
                            padding: 20px;
                            background-color: #1a252f;
                        }

                        #calc-display {
                            width: 100%;
                            height: 60px;
                            background: transparent !important;
                            border: none;
                            color: #fff;
                            font-size: 2.5rem;
                            text-align: right;
                            padding: 0;
                            margin: 0;
                            font-family: 'Courier New', Courier, monospace;
                        }

                        #calc-display:focus {
                            box-shadow: none;
                        }

                        .calc-body {
                            padding: 10px;
                            background-color: #2c3e50;
                            flex-grow: 1;
                            display: flex;
                            flex-direction: column;
                        }

                        .calc-row {
                            display: flex;
                            margin-bottom: 6px;
                            flex-grow: 1;
                        }

                        .calc-col {
                            flex: 1;
                            padding: 3px;
                            display: flex;
                        }

                        .calc-btn-pro {
                            height: 100%;
                            width: 100%;
                            border: none;
                            border-radius: 8px;
                            font-size: 1.5rem;
                            font-weight: 600;
                            transition: all 0.2s;
                            color: #fff;
                            cursor: pointer;
                            box-shadow: 0 3px 0 #1a252f;
                        }

                        .calc-btn-pro:active {
                            transform: translateY(3px);
                            box-shadow: 0 1px 0 #1a252f;
                        }

                        .btn-num {
                            background-color: #34495e;
                        }

                        .btn-num:hover {
                            background-color: #4e6a85;
                        }

                        .btn-op {
                            background-color: #e67e22;
                        }

                        .btn-op:hover {
                            background-color: #f39c12;
                        }

                        .btn-equal {
                            background-color: #27ae60;
                        }

                        .btn-equal:hover {
                            background-color: #2ecc71;
                        }

                        .btn-clear {
                            background-color: #c0392b;
                        }

                        .btn-clear:hover {
                            background-color: #e74c3c;
                        }

                        .btn-util {
                            background-color: #7f8c8d;
                        }

                        .btn-util:hover {
                            background-color: #95a5a6;
                        }
                    </style>
                    <div class="row">
                        <div class="col-md-12">
                            <div class="calc-static-container">
                                <div class="calc-modal-content">
                                    <div class="calc-header">
                                        <h5 class="calc-title">CASIO PRO</h5>
                                    </div>
                                    <div class="calc-display-container">
                                        <input type="text" id="calc-display" readonly value="0">
                                    </div>
                                    <div class="calc-body">
                                        <div class="calc-row">
                                            <div class="calc-col"><button type="button" class="btn calc-btn-pro btn-clear"
                                                    id="calc-clear">AC</button></div>
                                            <div class="calc-col"><button type="button" class="btn calc-btn-pro btn-util"
                                                    id="calc-backspace"><i class="fa fa-backward"></i></button></div>
                                            <div class="calc-col"><button type="button"
                                                    class="btn calc-btn-pro btn-util calc-op-pro">%</button></div>
                                            <div class="calc-col"><button type="button"
                                                    class="btn calc-btn-pro btn-op calc-op-pro">/</button></div>
                                        </div>
                                        <div class="calc-row">
                                            <div class="calc-col"><button type="button"
                                                    class="btn calc-btn-pro btn-num calc-num-pro">7</button></div>
                                            <div class="calc-col"><button type="button"
                                                    class="btn calc-btn-pro btn-num calc-num-pro">8</button></div>
                                            <div class="calc-col"><button type="button"
                                                    class="btn calc-btn-pro btn-num calc-num-pro">9</button></div>
                                            <div class="calc-col"><button type="button"
                                                    class="btn calc-btn-pro btn-op calc-op-pro">*</button></div>
                                        </div>
                                        <div class="calc-row">
                                            <div class="calc-col"><button type="button"
                                                    class="btn calc-btn-pro btn-num calc-num-pro">4</button></div>
                                            <div class="calc-col"><button type="button"
                                                    class="btn calc-btn-pro btn-num calc-num-pro">5</button></div>
                                            <div class="calc-col"><button type="button"
                                                    class="btn calc-btn-pro btn-num calc-num-pro">6</button></div>
                                            <div class="calc-col"><button type="button"
                                                    class="btn calc-btn-pro btn-op calc-op-pro">-</button></div>
                                        </div>
                                        <div class="calc-row">
                                            <div class="calc-col"><button type="button"
                                                    class="btn calc-btn-pro btn-num calc-num-pro">1</button></div>
                                            <div class="calc-col"><button type="button"
                                                    class="btn calc-btn-pro btn-num calc-num-pro">2</button></div>
                                            <div class="calc-col"><button type="button"
                                                    class="btn calc-btn-pro btn-num calc-num-pro">3</button></div>
                                            <div class="calc-col"><button type="button"
                                                    class="btn calc-btn-pro btn-op calc-op-pro">+</button></div>
                                        </div>
                                        <div class="calc-row">
                                            <div class="calc-col" style="flex: 2;"><button type="button"
                                                    class="btn calc-btn-pro btn-num calc-num-pro">0</button></div>
                                            <div class="calc-col"><button type="button"
                                                    class="btn calc-btn-pro btn-num calc-num-pro">.</button></div>
                                            <div class="calc-col"><button type="button" class="btn calc-btn-pro btn-equal"
                                                    id="calc-equal">=</button></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-12 mt-1 product-list-container">
                        <table id="product-table" class="table no-shadow product-list">
                            <thead class="d-none">
                                <tr>
                                    <th></th>
                                    <th></th>
                                    <th></th>
                                    <th></th>
                                    <th></th>
                                </tr>
                            </thead>
                            <tbody>
                                @for ($i = 0; $i < ceil($product_number / 5); $i++)
                                    <tr>
                                        <td class="product-img sound-btn" title="{{$lims_product_list[0 + $i * 5]->name}}"
                                            data-product="{{$lims_product_list[0 + $i * 5]->code . ' (' . $lims_product_list[0 + $i * 5]->name . ')'}}">
                                            <img src="{{url('images/product', $lims_product_list[0 + $i * 5]->base_image)}}"
                                                width="100%" />
                                            <p>{{$lims_product_list[0 + $i * 5]->name}}</p>
                                            <span>{{$lims_product_list[0 + $i * 5]->code}}</span>
                                        </td>
                                        @if(!empty($lims_product_list[1 + $i * 5]))
                                            <td class="product-img sound-btn" title="{{$lims_product_list[1 + $i * 5]->name}}"
                                                data-product="{{$lims_product_list[1 + $i * 5]->code . ' (' . $lims_product_list[1 + $i * 5]->name . ')'}}">
                                                <img src="{{url('images/product', $lims_product_list[1 + $i * 5]->base_image)}}"
                                                    width="100%" />
                                                <p>{{$lims_product_list[1 + $i * 5]->name}}</p>
                                                <span>{{$lims_product_list[1 + $i * 5]->code}}</span>
                                            </td>
                                        @else
                                            <td style="border:none;"></td>
                                        @endif
                                        @if(!empty($lims_product_list[2 + $i * 5]))
                                            <td class="product-img sound-btn" title="{{$lims_product_list[2 + $i * 5]->name}}"
                                                data-product="{{$lims_product_list[2 + $i * 5]->code . ' (' . $lims_product_list[2 + $i * 5]->name . ')'}}">
                                                <img src="{{url('images/product', $lims_product_list[2 + $i * 5]->base_image)}}"
                                                    width="100%" />
                                                <p>{{$lims_product_list[2 + $i * 5]->name}}</p>
                                                <span>{{$lims_product_list[2 + $i * 5]->code}}</span>
                                            </td>
                                        @else
                                            <td style="border:none;"></td>
                                        @endif
                                        @if(!empty($lims_product_list[3 + $i * 5]))
                                            <td class="product-img sound-btn" title="{{$lims_product_list[3 + $i * 5]->name}}"
                                                data-product="{{$lims_product_list[3 + $i * 5]->code . ' (' . $lims_product_list[3 + $i * 5]->name . ')'}}">
                                                <img src="{{url('images/product', $lims_product_list[3 + $i * 5]->base_image)}}"
                                                    width="100%" />
                                                <p>{{$lims_product_list[3 + $i * 5]->name}}</p>
                                                <span>{{$lims_product_list[3 + $i * 5]->code}}</span>
                                            </td>
                                        @else
                                            <td style="border:none;"></td>
                                        @endif
                                        @if(!empty($lims_product_list[4 + $i * 5]))
                                            <td class="product-img sound-btn" title="{{$lims_product_list[4 + $i * 5]->name}}"
                                                data-product="{{$lims_product_list[4 + $i * 5]->code . ' (' . $lims_product_list[4 + $i * 5]->name . ')'}}">
                                                <img src="{{url('images/product', $lims_product_list[4 + $i * 5]->base_image)}}"
                                                    width="100%" />
                                                <p>{{$lims_product_list[4 + $i * 5]->name}}</p>
                                                <span>{{$lims_product_list[4 + $i * 5]->code}}</span>
                                            </td>
                                        @else
                                            <td style="border:none;"></td>
                                        @endif
                                    </tr>
                                @endfor
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            <!-- product edit modal -->
            <div id="editModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
                class="modal fade text-left">
                <div role="document" class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 id="modal_header" class="modal-title"></h5>
                            <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span
                                    aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                        </div>
                        <div class="modal-body">
                            <form>
                                <div class="row modal-element">
                                    <div class="col-md-4 form-group">
                                        <label>Quantity</label>
                                        <input type="text" name="edit_qty" class="form-control numkey">
                                    </div>
                                    <div class="col-md-4 form-group">
                                        <label>Unit Discount</label>
                                        <input type="text" name="edit_discount" class="form-control numkey">
                                    </div>
                                    <div class="col-md-4 form-group">
                                        <label>Unit Price</label>
                                        <input type="text" name="edit_unit_price" class="form-control numkey" step="any">
                                    </div>
                                    <?php
    $tax_name_all[] = 'No Tax';
    $tax_rate_all[] = 0;
    foreach ($lims_tax_list as $tax) {
        $tax_name_all[] = $tax->name;
        $tax_rate_all[] = $tax->rate;
    }
                                                                                                                                ?>
                                    <div class="col-md-4 form-group">
                                        <label>Tax Rate</label>
                                        <select name="edit_tax_rate" class="form-control selectpicker">
                                            @foreach($tax_name_all as $key => $name)
                                                <option value="{{$key}}">{{$name}}</option>
                                            @endforeach
                                        </select>
                                    </div>
                                    <div id="edit_unit" class="col-md-4 form-group">
                                        <label>Product Unit</label>
                                        <select name="edit_unit" class="form-control selectpicker">
                                        </select>
                                    </div>
                                </div>
                                <button type="button" name="update_btn" class="btn btn-primary">update</button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
            <!-- add customer modal -->
            <div id="addCustomer" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
                class="modal fade text-left">
                <div role="document" class="modal-dialog">
                    <div class="modal-content">
                        {!! Form::open(['route' => 'customer.store', 'method' => 'post', 'files' => true]) !!}
                        <div class="modal-header">
                            <h5 id="exampleModalLabel" class="modal-title">Add Customer</h5>
                            <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span
                                    aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                        </div>
                        <div class="modal-body">
                            <p class="italic">
                                <small>The field labels marked with * are required input fields.</small>
                            </p>
                            <div class="form-group">
                                <label>Customer Group *</strong> </label>
                                <select required class="form-control selectpicker" name="customer_group_id">
                                    @foreach($lims_customer_group_all as $customer_group)
                                        <option value="{{$customer_group->id}}">{{$customer_group->name}}</option>
                                    @endforeach
                                </select>
                            </div>
                            <div class="form-group">
                                <label>name *</strong> </label>
                                <input type="text" name="customer_name" required class="form-control">
                            </div>
                            <div class="form-group">
                                <label>Email</label>
                                <input type="text" name="email" placeholder="example@example.com" class="form-control">
                            </div>
                            <div class="form-group">
                                <label>Phone Number *</label>
                                <input type="text" name="phone_number" required class="form-control">
                            </div>
                            <div class="form-group">
                                <label>Tax Number</label>
                                <input type="text" name="tax_no" class="form-control">
                            </div>
                            <div class="form-group">
                                <label>Address *</label>
                                <input type="text" name="address" required class="form-control">
                            </div>
                            <div class="form-group">
                                <label>City *</label>
                                <input type="text" name="city" required class="form-control">
                            </div>
                            <div class="form-group">
                                <input type="hidden" name="pos" value="1">
                                <input type="submit" value="submit" class="btn btn-primary">
                            </div>
                        </div>
                        {{ Form::close() }}
                    </div>
                </div>
            </div>
            <!-- recent transaction modal -->
            <div id="recentTransaction" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
                class="modal fade text-left">
                <div role="document" class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 id="exampleModalLabel" class="modal-title">Recent Transaction
                                <div class="badge badge-primary">latest 10</div>
                            </h5>
                            <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span
                                    aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                        </div>
                        <div class="modal-body">
                            <ul class="nav nav-tabs" role="tablist">
                                <li class="nav-item">
                                    <a class="nav-link active" href="#sale-latest" role="tab" data-toggle="tab">Sale</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="#draft-latest" role="tab" data-toggle="tab">Draft</a>
                                </li>
                            </ul>
                            <div class="tab-content">
                                <div role="tabpanel" class="tab-pane show active" id="sale-latest">
                                    <div class="table-responsive">
                                        <table class="table premium-table table-hover">
                                            <thead>
                                                <tr>
                                                    <th>date</th>
                                                    <th>reference</th>
                                                    <th>customer</th>
                                                    <th>grand total</th>
                                                    <th>action</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                @foreach($recent_sale as $sale)
                                                    <?php    $customer = DB::table('customers')->find($sale->customer_id); ?>
                                                    <tr>
                                                        <td>{{date('d-m-Y', strtotime($sale->created_at))}}</td>
                                                        <td>{{$sale->reference_no}}</td>
                                                        <td>{{$customer->name}}</td>
                                                        <td>{{$sale->grand_total}}</td>
                                                        <td>
                                                            <div class="btn-group">
                                                                @if(in_array("sales-edit", $all_permission))
                                                                    <a href="{{ route('sales.edit', $sale->id) }}"
                                                                        class="btn btn-success btn-sm" title="Edit"><i
                                                                            class="dripicons-document-edit"></i></a>&nbsp;
                                                                @endif
                                                                @if(in_array("sales-delete", $all_permission))
                                                                    {{ Form::open(['route' => ['sales.destroy', $sale->id], 'method' => 'DELETE']) }}
                                                                    <button type="submit" class="btn btn-danger btn-sm"
                                                                        onclick="return confirmDelete()" title="Delete"><i
                                                                            class="dripicons-trash"></i></button>
                                                                    {{ Form::close() }}
                                                                @endif
                                                            </div>
                                                        </td>
                                                    </tr>
                                                @endforeach
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                                <div role="tabpanel" class="tab-pane fade" id="draft-latest">
                                    <div class="table-responsive">
                                        <table class="table premium-table table-hover">
                                            <thead>
                                                <tr>
                                                    <th>date</th>
                                                    <th>reference</th>
                                                    <th>customer</th>
                                                    <th>grand total</th>
                                                    <th>action</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                @foreach($recent_draft as $draft)
                                                    <?php    $customer = DB::table('customers')->find($draft->customer_id); ?>
                                                    <tr>
                                                        <td>{{date('d-m-Y', strtotime($draft->created_at))}}</td>
                                                        <td>{{$draft->reference_no}}</td>
                                                        <td>{{$customer->name}}</td>
                                                        <td>{{$draft->grand_total}}</td>
                                                        <td>
                                                            <div class="btn-group">
                                                                @if(in_array("sales-edit", $all_permission))
                                                                    <a href="{{url('sales/' . $draft->id . '/create') }}"
                                                                        class="btn btn-success btn-sm" title="Edit"><i
                                                                            class="dripicons-document-edit"></i></a>&nbsp;
                                                                @endif
                                                                @if(in_array("sales-delete", $all_permission))
                                                                    {{ Form::open(['route' => ['sales.destroy', $draft->id], 'method' => 'DELETE']) }}
                                                                    <button type="submit" class="btn btn-danger btn-sm"
                                                                        onclick="return confirmDelete()" title="Delete"><i
                                                                            class="dripicons-trash"></i></button>
                                                                    {{ Form::close() }}
                                                                @endif
                                                            </div>
                                                        </td>
                                                    </tr>
                                                @endforeach
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- add cash register modal -->
            <div id="cash-register-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
                class="modal fade text-left">
                <div role="document" class="modal-dialog">
                    <div class="modal-content">
                        {!! Form::open(['route' => 'cashRegister.store', 'method' => 'post']) !!}
                        <div class="modal-header">
                            <h5 id="exampleModalLabel" class="modal-title">Add Cash Register</h5>
                            <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span
                                    aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                        </div>
                        <div class="modal-body">
                            <p class="italic">
                                <small>The field labels marked with * are required input fields.</small>
                            </p>
                            <div class="row">
                                <div class="col-md-6 form-group warehouse-section">
                                    <label>Warehouse *</strong> </label>
                                    <select required name="warehouse_id" class="selectpicker form-control"
                                        data-live-search="true" data-live-search-style="begins" title="Select warehouse...">
                                        @foreach($lims_warehouse_list as $warehouse)
                                            <option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
                                        @endforeach
                                    </select>
                                </div>
                                <div class="col-md-6 form-group">
                                    <label>Cash in Hand *</strong> </label>
                                    <input type="number" name="cash_in_hand" required class="form-control">
                                </div>
                                <div class="col-md-12 form-group">
                                    <button type="submit" class="btn btn-primary">submit</button>
                                </div>
                            </div>
                        </div>
                        {{ Form::close() }}
                    </div>
                </div>
            </div>
            <!-- cash register details modal -->
            <div id="register-details-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
                aria-hidden="true" class="modal fade text-left">
                <div role="document" class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 id="exampleModalLabel" class="modal-title">Cash Register Details</h5>
                            <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span
                                    aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                        </div>
                        <div class="modal-body">
                            <p>Please review the transaction and payments.</p>
                            <div class="row">
                                <div class="col-md-12">
                                    <table class="table premium-table table-hover">
                                        <tbody>
                                            <tr>
                                                <td>Cash in Hand:</td>
                                                <td id="cash_in_hand" class="text-right">0</td>
                                            </tr>
                                            <tr>
                                                <td>Total Sale Amount:</td>
                                                <td id="total_sale_amount" class="text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Total Payment:</td>
                                                <td id="total_payment" class="text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Cash Payment:</td>
                                                <td id="cash_payment" class="text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Credit Card Payment:</td>
                                                <td id="credit_card_payment" class="text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Cheque Payment:</td>
                                                <td id="cheque_payment" class="text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Gift Card Payment:</td>
                                                <td id="gift_card_payment" class="text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Deposit Payment:</td>
                                                <td id="deposit_payment" class="text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Paypal Payment:</td>
                                                <td id="paypal_payment" class="text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Total Sale Return:</td>
                                                <td id="total_sale_return" class="text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Total Expense:</td>
                                                <td id="total_expense" class="text-right"></td>
                                            </tr>
                                            <tr>
                                                <td><strong>Total Cash:</strong></td>
                                                <td id="total_cash" class="text-right"></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                                <div class="col-md-6" id="closing-section">
                                    <form action="{{route('cashRegister.close')}}" method="POST">
                                        @csrf
                                        <input type="hidden" name="cash_register_id">
                                        <button type="submit" class="btn btn-primary">Close Register</button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- today sale modal -->
            <div id="today-sale-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
                class="modal fade text-left">
                <div role="document" class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 id="exampleModalLabel" class="modal-title">Today Sale</h5>
                            <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span
                                    aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                        </div>
                        <div class="modal-body">
                            <p>Please review the transaction and payments.</p>
                            <div class="row">
                                <div class="col-md-12">
                                    <table class="table premium-table table-hover">
                                        <tbody>
                                            <tr>
                                                <td>Total Sale Amount:</td>
                                                <td class="total_sale_amount text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Cash Payment:</td>
                                                <td class="cash_payment text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Credit Card Payment:</td>
                                                <td class="credit_card_payment text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Cheque Payment:</td>
                                                <td class="cheque_payment text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Gift Card Payment:</td>
                                                <td class="gift_card_payment text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Deposit Payment:</td>
                                                <td class="deposit_payment text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Paypal Payment:</td>
                                                <td class="paypal_payment text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Total Payment:</td>
                                                <td class="total_payment text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Total Sale Return:</td>
                                                <td class="total_sale_return text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Total Expense:</td>
                                                <td class="total_expense text-right"></td>
                                            </tr>
                                            <tr>
                                                <td><strong>Total Cash:</strong></td>
                                                <td class="total_cash text-right"></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- today profit modal -->
            <div id="today-profit-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
                class="modal fade text-left">
                <div role="document" class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 id="exampleModalLabel" class="modal-title">Today Profit</h5>
                            <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span
                                    aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                        </div>
                        <div class="modal-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <select required name="warehouseId" class="form-control">
                                        <option value="0">All Warehouse</option>
                                        @foreach($lims_warehouse_list as $warehouse)
                                            <option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
                                        @endforeach
                                    </select>
                                </div>
                                <div class="col-md-12 mt-2">
                                    <table class="table premium-table table-hover">
                                        <tbody>
                                            <tr>
                                                <td>Product Revenue:</td>
                                                <td class="product_revenue text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Product Cost:</td>
                                                <td class="product_cost text-right"></td>
                                            </tr>
                                            <tr>
                                                <td>Expense:</td>
                                                <td class="expense_amount text-right"></td>
                                            </tr>
                                            <tr>
                                                <td><strong>Profit:</strong></td>
                                                <td class="profit text-right"></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        </div>
    </section>


    <!-- camera scan modal -->
    <div id="camera-scan-modal" tabindex="-1" role="dialog" aria-labelledby="cameraScanModalLabel" aria-hidden="true"
        class="modal fade text-left">
        <div role="document" class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 id="cameraScanModalLabel" class="modal-title">Scan Product</h5>
                    <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span aria-hidden="true"><i
                                class="dripicons-cross"></i></span></button>
                </div>
                <div class="modal-body">
                    <div class="form-group mb-3">
                        <label>Select Camera:</label>
                        <select class="form-control" id="camera-selector">
                            <option value="environment" selected>Back Camera (Environment)</option>
                            <option value="user">Front Camera (User)</option>
                        </select>
                    </div>
                    <div id="reader" style="width: 100%"></div>
                </div>
            </div>
        </div>
    </div>
    <!-- end camera scan modal -->

    <!-- end camera scan modal -->
@endsection


@push('scripts')
    <script type="text/javascript">

        $("ul#sale").siblings('a').attr('aria-expanded', 'true');
        $("ul#sale").addClass("show");
        $("ul#sale #sale-pos-menu").addClass("active");

        var public_key = <?php echo json_encode($lims_pos_setting_data->stripe_public_key) ?>;
        var alert_product = <?php echo json_encode($alert_product) ?>;
        var currency = <?php echo json_encode($currency) ?>;
        var role_discount_limit = {{ $role_discount_limit ?? 0 }};
        var valid;

        $('.date').datepicker({
            format: "yyyy-mm-dd",
            autoclose: true,
            todayHighlight: true
        });

        // array data depend on warehouse
        var lims_product_array = [];
        var product_code = [];
        var global_discount_percentage = 0;
        var product_name = [];
        var product_qty = [];
        var product_type = [];
        var product_id = [];
        var product_list = [];
        var qty_list = [];

        // array data with selection
        var product_price = [];
        var product_original_price = [];
        var product_discount = [];
        var tax_rate = [];
        var tax_name = [];
        var tax_method = [];
        var unit_name = [];
        var unit_operator = [];
        var unit_operation_value = [];
        var is_imei = [];
        var gift_card_amount = [];
        var gift_card_expense = [];

        // temporary array
        var temp_unit_name = [];
        var temp_unit_operator = [];
        var temp_unit_operation_value = [];

        var deposit = <?php echo json_encode($deposit) ?>;
        var points = <?php echo json_encode($points) ?>;
        var reward_point_setting = <?php echo json_encode($lims_reward_point_setting_data) ?>;

        var product_row_number = <?php echo json_encode($lims_pos_setting_data->product_number) ?>;
        var rowindex;
        var customer_group_rate;
        var row_product_price;
        var pos;
        var keyboard_active = <?php echo json_encode($keybord_active); ?>;
        var role_id = <?php echo json_encode(\Auth::user()->role_id) ?>;
        var warehouse_id = <?php echo json_encode(\Auth::user()->warehouse_id) ?>;
        var biller_id = <?php echo json_encode(\Auth::user()->biller_id) ?>;
        var coupon_list = <?php echo json_encode($lims_coupon_list) ?>;
        var currency = <?php echo json_encode($currency) ?>;

        var localStorageQty = [];
        var localStorageProductId = [];
        var localStorageProductDiscount = [];
        var localStorageTaxRate = [];
        var localStorageNetUnitPrice = [];
        var localStorageTaxValue = [];
        var localStorageTaxName = [];
        var localStorageTaxMethod = [];
        var localStorageSubTotalUnit = [];
        var localStorageSubTotal = [];
        var localStorageProductCode = [];
        var localStorageSaleUnit = [];
        var localStorageTempUnitName = [];
        var localStorageSaleUnitOperator = [];
        var localStorageSaleUnitOperationValue = [];

        // Clear localStorage to make POS fresh on every refresh
        localStorage.removeItem("tbody-id");
        localStorage.removeItem("localStorageQty");
        localStorage.removeItem("localStorageProductId");
        localStorage.removeItem("localStorageProductDiscount");
        localStorage.removeItem("localStorageTaxRate");
        localStorage.removeItem("localStorageNetUnitPrice");
        localStorage.removeItem("localStorageTaxValue");
        localStorage.removeItem("localStorageTaxName");
        localStorage.removeItem("localStorageTaxMethod");
        localStorage.removeItem("localStorageSubTotalUnit");
        localStorage.removeItem("localStorageSubTotal");
        localStorage.removeItem("localStorageProductCode");
        localStorage.removeItem("localStorageSaleUnit");
        localStorage.removeItem("localStorageTempUnitName");
        localStorage.removeItem("localStorageSaleUnitOperator");
        localStorage.removeItem("localStorageSaleUnitOperationValue");
        localStorage.removeItem("reference-no");
        localStorage.removeItem("order-discount");
        localStorage.removeItem("order-tax-rate-select");
        localStorage.removeItem("shipping-cost-val");

        $("#reference-no").val(getSavedValue("reference-no"));
        $("#order-discount").val(getSavedValue("order-discount"));
        $("#order-tax-rate-select").val(getSavedValue("order-tax-rate-select"));


        $("#shipping-cost-val").val(getSavedValue("shipping-cost-val"));

        if (localStorage.getItem("tbody-id")) {
            $("#tbody-id").html(localStorage.getItem("tbody-id"));
        }

        function saveValue(e) {
            var id = e.id;  // get the sender's id to save it.
            var val = e.value; // get the value.
            localStorage.setItem(id, val);// Every time user writing something, the localStorage's value will override.
        }
        //get the saved value function - return the value of "v" from localStorage.
        function getSavedValue(v) {
            if (!localStorage.getItem(v)) {
                return "";// You can change this to your defualt value.
            }
            return localStorage.getItem(v);
        }

        if (getSavedValue("localStorageQty")) {
            localStorageQty = getSavedValue("localStorageQty").split(",");
            localStorageProductDiscount = getSavedValue("localStorageProductDiscount").split(",");
            localStorageTaxRate = getSavedValue("localStorageTaxRate").split(",");
            localStorageNetUnitPrice = getSavedValue("localStorageNetUnitPrice").split(",");
            localStorageTaxValue = getSavedValue("localStorageTaxValue").split(",");
            localStorageTaxName = getSavedValue("localStorageTaxName").split(",");
            localStorageTaxMethod = getSavedValue("localStorageTaxMethod").split(",");
            localStorageSubTotalUnit = getSavedValue("localStorageSubTotalUnit").split(",");
            localStorageSubTotal = getSavedValue("localStorageSubTotal").split(",");
            localStorageProductId = getSavedValue("localStorageProductId").split(",");
            localStorageProductCode = getSavedValue("localStorageProductCode").split(",");
            localStorageSaleUnit = getSavedValue("localStorageSaleUnit").split(",");
            localStorageTempUnitName = getSavedValue("localStorageTempUnitName").split(",,");
            localStorageSaleUnitOperator = getSavedValue("localStorageSaleUnitOperator").split(",,");
            localStorageSaleUnitOperationValue = getSavedValue("localStorageSaleUnitOperationValue").split(",,");
            /*localStorageQty.pop();
            localStorage.setItem("localStorageQty", localStorageQty);*/
            for (var i = 0; i < localStorageQty.length; i++) {
                $('table.order-list tbody tr:nth-child(' + (i + 1) + ') .qty').val(localStorageQty[i]);
                $('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.discount-value').val(localStorageProductDiscount[i]);
                $('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.tax-rate').val(localStorageTaxRate[i]);
                $('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.net_unit_price').val(localStorageNetUnitPrice[i]);
                $('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.tax-value').val(localStorageTaxValue[i]);
                $('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.tax-name').val(localStorageTaxName[i]);
                $('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.tax-method').val(localStorageTaxMethod[i]);
                $('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.product-price').text(localStorageSubTotalUnit[i]);
                $('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.sub-total').text(localStorageSubTotal[i]);
                $('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.subtotal-value').val(localStorageSubTotal[i]);
                $('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.product-id').val(localStorageProductId[i]);
                $('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.product-code').val(localStorageProductCode[i]);
                $('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.sale-unit').val(localStorageSaleUnit[i]);
                if (i == 0) {
                    localStorageTempUnitName[i] += ',';
                    localStorageSaleUnitOperator[i] += ',';
                    localStorageSaleUnitOperationValue[i] += ',';
                }
                $('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.sale-unit-operator').val(localStorageSaleUnitOperator[i]);
                $('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.sale-unit-operation-value').val(localStorageSaleUnitOperationValue[i]);

                product_price.push(parseFloat($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.product_price').val()));
                var quantity = parseFloat($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.qty').val());
                product_discount.push(parseFloat(localStorageProductDiscount[i] / localStorageQty[i]).toFixed(2));
                tax_rate.push(parseFloat($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.tax-rate').val()));
                tax_name.push($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.tax-name').val());
                tax_method.push($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.tax-method').val());
                temp_unit_name = $('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.sale-unit').val().split(',');
                unit_name.push(localStorageTempUnitName[i]);
                unit_operator.push($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.sale-unit-operator').val());
                unit_operation_value.push($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.sale-unit-operation-value').val());
                $('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.sale-unit').val(temp_unit_name[0]);
                calculateTotal();
                //calculateRowProductData(localStorageQty[i]);
            }
        }


        $('.selectpicker').selectpicker({
            style: 'btn-link',
        });

        if (keyboard_active == 1) {

            $("input.numkey:text").keyboard({
                usePreview: false,
                layout: 'custom',
                display: {
                    'accept': '&#10004;',
                    'cancel': '&#10006;'
                },
                customLayout: {
                    'normal': ['1 2 3', '4 5 6', '7 8 9', '0 {dec} {bksp}', '{clear} {cancel} {accept}']
                },
                restrictInput: true, // Prevent keys not in the displayed keyboard from being typed in
                preventPaste: true,  // prevent ctrl-v and right click
                autoAccept: true,
                css: {
                    // input & preview
                    // keyboard container
                    container: 'center-block dropdown-menu', // jumbotron
                    // default state
                    buttonDefault: 'btn btn-default',
                    // hovered button
                    buttonHover: 'btn-primary',
                    // Action keys (e.g. Accept, Cancel, Tab, etc);
                    // this replaces "actionClass" option
                    buttonAction: 'active'
                },
            });

            $('input[type="text"]').keyboard({
                usePreview: false,
                autoAccept: true,
                autoAcceptOnEsc: true,
                css: {
                    // input & preview
                    // keyboard container
                    container: 'center-block dropdown-menu', // jumbotron
                    // default state
                    buttonDefault: 'btn btn-default',
                    // hovered button
                    buttonHover: 'btn-primary',
                    // Action keys (e.g. Accept, Cancel, Tab, etc);
                    // this replaces "actionClass" option
                    buttonAction: 'active',
                    // used when disabling the decimal button {dec}
                    // when a decimal exists in the input area
                    buttonDisabled: 'disabled'
                },
                change: function (e, keyboard) {
                    keyboard.$el.val(keyboard.$preview.val())
                    keyboard.$el.trigger('propertychange')
                }
            });

            $('textarea').keyboard({
                usePreview: false,
                autoAccept: true,
                autoAcceptOnEsc: true,
                css: {
                    // input & preview
                    // keyboard container
                    container: 'center-block dropdown-menu', // jumbotron
                    // default state
                    buttonDefault: 'btn btn-default',
                    // hovered button
                    buttonHover: 'btn-primary',
                    // Action keys (e.g. Accept, Cancel, Tab, etc);
                    // this replaces "actionClass" option
                    buttonAction: 'active',
                    // used when disabling the decimal button {dec}
                    // when a decimal exists in the input area
                    buttonDisabled: 'disabled'
                },
                change: function (e, keyboard) {
                    keyboard.$el.val(keyboard.$preview.val())
                    keyboard.$el.trigger('propertychange')
                }
            });

            $('#lims_productcodeSearch').keyboard().autocomplete().addAutocomplete({
                // add autocomplete window positioning
                // options here (using position utility)
                position: {
                    of: '#lims_productcodeSearch',
                    my: 'top+18px',
                    at: 'center',
                    collision: 'flip'
                }
            });
        }

        $("li#notification-icon").on("click", function (argument) {
            $.get('notifications/mark-as-read', function (data) {
                $("span.notification-number").text(alert_product);
            });
        });

        $("#register-details-btn").on("click", function (e) {
            e.preventDefault();
            $.ajax({
                url: 'cash-register/showDetails/' + warehouse_id,
                type: "GET",
                success: function (data) {
                    $('#register-details-modal #cash_in_hand').text(data['cash_in_hand']);
                    $('#register-details-modal #total_sale_amount').text(data['total_sale_amount']);
                    $('#register-details-modal #total_payment').text(data['total_payment']);
                    $('#register-details-modal #cash_payment').text(data['cash_payment']);
                    $('#register-details-modal #credit_card_payment').text(data['credit_card_payment']);
                    $('#register-details-modal #cheque_payment').text(data['cheque_payment']);
                    $('#register-details-modal #gift_card_payment').text(data['gift_card_payment']);
                    $('#register-details-modal #deposit_payment').text(data['deposit_payment']);
                    $('#register-details-modal #paypal_payment').text(data['paypal_payment']);
                    $('#register-details-modal #total_sale_return').text(data['total_sale_return']);
                    $('#register-details-modal #total_expense').text(data['total_expense']);
                    $('#register-details-modal #total_cash').text(data['total_cash']);
                    $('#register-details-modal input[name=cash_register_id]').val(data['id']);
                }
            });
            $('#register-details-modal').modal('show');
        });

        $("#today-sale-btn").on("click", function (e) {
            e.preventDefault();
            $.ajax({
                url: 'sales/today-sale/',
                type: "GET",
                success: function (data) {
                    $('#today-sale-modal .total_sale_amount').text(data['total_sale_amount']);
                    $('#today-sale-modal .total_payment').text(data['total_payment']);
                    $('#today-sale-modal .cash_payment').text(data['cash_payment']);
                    $('#today-sale-modal .credit_card_payment').text(data['credit_card_payment']);
                    $('#today-sale-modal .cheque_payment').text(data['cheque_payment']);
                    $('#today-sale-modal .gift_card_payment').text(data['gift_card_payment']);
                    $('#today-sale-modal .deposit_payment').text(data['deposit_payment']);
                    $('#today-sale-modal .paypal_payment').text(data['paypal_payment']);
                    $('#today-sale-modal .total_sale_return').text(data['total_sale_return']);
                    $('#today-sale-modal .total_expense').text(data['total_expense']);
                    $('#today-sale-modal .total_cash').text(data['total_cash']);
                }
            });
            $('#today-sale-modal').modal('show');
        });

        $("#today-profit-btn").on("click", function (e) {
            e.preventDefault();
            calculateTodayProfit(0);
        });

        $("#today-profit-modal select[name=warehouseId]").on("change", function () {
            calculateTodayProfit($(this).val());
        });

        function calculateTodayProfit(warehouse_id) {
            $.ajax({
                url: 'sales/today-profit/' + warehouse_id,
                type: "GET",
                success: function (data) {
                    $('#today-profit-modal .product_revenue').text(data['product_revenue']);
                    $('#today-profit-modal .product_cost').text(data['product_cost']);
                    $('#today-profit-modal .expense_amount').text(data['expense_amount']);
                    $('#today-profit-modal .profit').text(data['profit']);
                }
            });
            $('#today-profit-modal').modal('show');
        }

        if (role_id > 2) {
            $('#biller_id').addClass('d-none');
            $('#warehouse_id').addClass('d-none');
            $('select[name=warehouse_id]').val(warehouse_id);
            $('select[name=biller_id]').val(biller_id);
            isCashRegisterAvailable(warehouse_id);
        }
        else {
            if (getSavedValue("warehouse_id")) {
                warehouse_id = getSavedValue("warehouse_id");
            }
            else {
                warehouse_id = $("input[name='warehouse_id_hidden']").val();
            }

            if (getSavedValue("biller_id")) {
                biller_id = getSavedValue("biller_id");
            }
            else {
                biller_id = $("input[name='biller_id_hidden']").val();
            }
            $('select[name=warehouse_id]').val(warehouse_id);
            $('select[name=biller_id]').val(biller_id);
        }

        if (getSavedValue("biller_id")) {
            $('select[name=customer_id]').val(getSavedValue("customer_id"));
        }
        else {
            $('select[name=customer_id]').val($("input[name='customer_id_hidden']").val());
        }

        $('.selectpicker').selectpicker('refresh');

        var id = $("#customer_id").val();
        $.get('sales/getcustomergroup/' + id, function (data) {
            customer_group_rate = (data / 100);
        });

        var id = $("#warehouse_id").val();
        $.get('sales/getproduct/' + id, function (data) {
            lims_product_array = [];
            product_code = data[0];
            product_name = data[1];
            product_qty = data[2];
            product_type = data[3];
            product_id = data[4];
            product_list = data[5];
            qty_list = data[6];
            product_warehouse_price = data[7];
            batch_no = data[8];
            product_batch_id = data[9];
            $.each(product_code, function (index) {
                lims_product_array.push(product_code[index] + ' (' + product_name[index] + ')');
            });
        });

        //isCashRegisterAvailable(id);

        function isCashRegisterAvailable(warehouse_id) {
            $.ajax({
                url: 'cash-register/check-availability/' + warehouse_id,
                type: "GET",
                success: function (data) {
                    if (data == 'false') {
                        $("#register-details-btn").addClass('d-none');
                        $('#cash-register-modal select[name=warehouse_id]').val(warehouse_id);

                        if (role_id <= 2)
                            $("#cash-register-modal .warehouse-section").removeClass('d-none');
                        else
                            $("#cash-register-modal .warehouse-section").addClass('d-none');

                        $('.selectpicker').selectpicker('refresh');
                        $("#cash-register-modal").modal('show');
                    }
                    else
                        $("#register-details-btn").removeClass('d-none');
                }
            });
        }

        if (keyboard_active == 1) {
            $('#lims_productcodeSearch').bind('keyboardChange', function (e, keyboard, el) {
                var customer_id = $('#customer_id').val();
                var warehouse_id = $('select[name="warehouse_id"]').val();
                temp_data = $('#lims_productcodeSearch').val();
                if (!customer_id) {
                    $('#lims_productcodeSearch').val(temp_data.substring(0, temp_data.length - 1));
                    alert('Please select Customer!');
                }
                else if (!warehouse_id) {
                    $('#lims_productcodeSearch').val(temp_data.substring(0, temp_data.length - 1));
                    alert('Please select Warehouse!');
                }
            });
        }
        else {
            $('#lims_productcodeSearch').on('input', function () {
                var customer_id = $('#customer_id').val();
                var warehouse_id = $('#warehouse_id').val();
                temp_data = $('#lims_productcodeSearch').val();
                if (!customer_id) {
                    $('#lims_productcodeSearch').val(temp_data.substring(0, temp_data.length - 1));
                    alert('Please select Customer!');
                }
                else if (!warehouse_id) {
                    $('#lims_productcodeSearch').val(temp_data.substring(0, temp_data.length - 1));
                    alert('Please select Warehouse!');
                }

            });
        }

        $("#print-btn").on("click", function () {
            var divToPrint = document.getElementById('sale-details');
            var newWin = window.open('', 'Print-Window');
            newWin.document.open();
            newWin.document.write('<link rel="stylesheet" href="<?php echo asset('vendor/bootstrap/css/bootstrap.min.css') ?>" type="text/css"><style type="text/css">@media print {.modal-dialog { max-width: 1000px;} }</style><body onload="window.print()">' + divToPrint.innerHTML + '</body>');
            newWin.document.close();
            setTimeout(function () { newWin.close(); }, 10);
        });



        function populateProduct(data) {
            var tableData = '<table id="product-table" class="table no-shadow product-list"> <thead class="d-none"> <tr> <th></th> <th></th> <th></th> <th></th> <th></th> </tr></thead> <tbody><tr>';

            if (Object.keys(data).length != 0) {
                $.each(data['name'], function (index) {
                    var product_info = data['code'][index] + ' (' + data['name'][index] + ')';
                    if (index % 5 == 0 && index != 0)
                        tableData += '</tr><tr><td class="product-img sound-btn" title="' + data['name'][index] + '" data-product = "' + product_info + '"><img  src="images/product/' + data['image'][index] + '" width="100%" /><p>' + data['name'][index] + '</p><span>' + data['code'][index] + '</span></td>';
                    else
                        tableData += '<td class="product-img sound-btn" title="' + data['name'][index] + '" data-product = "' + product_info + '"><img  src="images/product/' + data['image'][index] + '" width="100%" /><p>' + data['name'][index] + '</p><span>' + data['code'][index] + '</span></td>';
                });

                if (data['name'].length % 5) {
                    var number = 5 - (data['name'].length % 5);
                    while (number > 0) {
                        tableData += '<td style="border:none;"></td>';
                        number--;
                    }
                }

                tableData += '</tr></tbody></table>';
                $(".product-list-container").html(tableData);
                $('#product-table').DataTable({
                    "order": [],
                    'pageLength': product_row_number,
                    'language': {
                        'emptyTable': ' ',
                        'zeroRecords': ' ',
                        'paginate': {
                            'previous': '<i class="fa fa-angle-left"></i>',
                            'next': '<i class="fa fa-angle-right"></i>'
                        }
                    },
                    dom: 'tp'
                });
                $('table.product-list').hide();
                $('table.product-list').show(500);
            }
            else {
                tableData += '<td class="text-center">No data avaialable</td></tr></tbody></table>'
                $(".product-list-container").html(tableData);
            }
        }

        // Destroy custom scrollbar for POS elements
        setTimeout(function () {
            $('.transaction-list, .right-sidebar').mCustomScrollbar('destroy');
        }, 500);

        $('select[name="customer_id"]').on('change', function () {
            saveValue(this);
            var id = $(this).val();
            $.get('sales/getcustomergroup/' + id, function (data) {
                customer_group_rate = (data / 100);
            });
        });

        $('select[name="biller_id"]').on('change', function () {
            saveValue(this);
        });

        $('select[name="warehouse_id"]').on('change', function () {
            saveValue(this);
            warehouse_id = $(this).val();
            $.get('sales/getproduct/' + warehouse_id, function (data) {
                lims_product_array = [];
                product_code = data[0];
                product_name = data[1];
                product_qty = data[2];
                product_type = data[3];
                product_id = data[4];
                product_list = data[5];
                qty_list = data[6];
                product_warehouse_price = data[7];
                batch_no = data[8];
                product_batch_id = data[9];
                $.each(product_code, function (index) {
                    lims_product_array.push(product_code[index] + ' (' + product_name[index] + ')');
                });
            });

            isCashRegisterAvailable(warehouse_id);
        });

        var lims_productcodeSearch = $('#lims_productcodeSearch');

        lims_productcodeSearch.autocomplete({
            source: function (request, response) {
                var matcher = new RegExp(".?" + $.ui.autocomplete.escapeRegex(request.term), "i");
                response($.grep(lims_product_array, function (item) {
                    return matcher.test(item);
                }));
            },
            response: function (event, ui) {
                if (ui.content.length == 1) {
                    var data = ui.content[0].value;
                    $(this).autocomplete("close");
                    productSearch(data);
                };
            },
            select: function (event, ui) {
                var data = ui.item.value;
                productSearch(data);
            },
        });

        $('#myTable').keyboard({
            accepted: function (event, keyboard, el) {
                checkQuantity(el.value, true);
            }
        });

        $("#myTable").on('click', '.plus', function () {
            rowindex = $(this).closest('tr').index();
            var qty = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ') .qty').val();

            if (!qty)
                qty = 1;
            else
                qty = parseFloat(qty) + 1;

            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ') .qty').val(qty);
            checkQuantity(String(qty), true);
            localStorage.setItem("tbody-id", $("table.order-list tbody").html());
        });

        $("#myTable").on('click', '.minus', function () {
            rowindex = $(this).closest('tr').index();
            var qty = parseFloat($('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ') .qty').val()) - 1;
            if (qty > 0) {
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ') .qty').val(qty);
            } else {
                qty = 1;
            }
            checkQuantity(String(qty), true);
        });

        $("#myTable").on("change", ".batch-no", function () {
            rowindex = $(this).closest('tr').index();
            var product_id = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.product-id').val();
            var warehouse_id = $('#warehouse_id').val();
            $.get('check-batch-availability/' + product_id + '/' + $(this).val() + '/' + warehouse_id, function (data) {
                console.log(data);
                if (data['message'] != 'ok') {
                    /*alert(data['message']);
                    $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.batch-no').val('');
                    $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.product-batch-id').val('');
                    */
                }
                else {
                    /*$('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.product-batch-id').val(data['product_batch_id']);*/
                    code = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.product-code').val();
                    pos = product_code.indexOf(code);
                    product_qty[pos] = data['qty'];
                }
            });
        });

        //Change quantity
        $("#myTable").on('input', '.qty', function () {
            rowindex = $(this).closest('tr').index();
            if ($(this).val() < 0 && $(this).val() != '') {
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ') .qty').val(1);
                alert("Quantity can't be less than 0");
            }
            checkQuantity($(this).val(), true);
        });

        $("#myTable").on('click', '.qty', function () {
            rowindex = $(this).closest('tr').index();
        });

        $(document).on('click', '.sound-btn', function () {
            var audio = $("#mysoundclip1")[0];
            audio.play();
        });

        $(document).on('click', '.product-img', function () {
            var customer_id = $('#customer_id').val();
            var warehouse_id = $('select[name="warehouse_id"]').val();
            if (!customer_id)
                alert('Please select Customer!');
            else if (!warehouse_id)
                alert('Please select Warehouse!');
            else {
                var data = $(this).data('product');
                data = data.split(" ");
                pos = product_code.indexOf(data[0]);
                if (pos < 0)
                    alert('Product is not avaialable in the selected warehouse');
                else {
                    productSearch(data[0]);
                }
            }
        });
        //Delete product
        $("table.order-list tbody").on("click", ".ibtnDel", function (event) {
            var audio = $("#mysoundclip2")[0];
            audio.play();
            rowindex = $(this).closest('tr').index();
            product_price.splice(rowindex, 1);
            product_original_price.splice(rowindex, 1);
            product_discount.splice(rowindex, 1);
            tax_rate.splice(rowindex, 1);
            tax_name.splice(rowindex, 1);
            tax_method.splice(rowindex, 1);
            unit_name.splice(rowindex, 1);
            unit_operator.splice(rowindex, 1);
            unit_operation_value.splice(rowindex, 1);

            localStorageProductId.splice(rowindex, 1);
            localStorageQty.splice(rowindex, 1);
            localStorageSaleUnit.splice(rowindex, 1);
            localStorageProductDiscount.splice(rowindex, 1);
            localStorageTaxRate.splice(rowindex, 1);
            localStorageNetUnitPrice.splice(rowindex, 1);
            localStorageTaxValue.splice(rowindex, 1);
            localStorageSubTotalUnit.splice(rowindex, 1);
            localStorageSubTotal.splice(rowindex, 1);
            localStorageProductCode.splice(rowindex, 1);

            localStorageTaxName.splice(rowindex, 1);
            localStorageTaxMethod.splice(rowindex, 1);
            localStorageTempUnitName.splice(rowindex, 1);
            localStorageSaleUnitOperator.splice(rowindex, 1);
            localStorageSaleUnitOperationValue.splice(rowindex, 1);

            localStorage.setItem("localStorageProductId", localStorageProductId);
            localStorage.setItem("localStorageQty", localStorageQty);
            localStorage.setItem("localStorageSaleUnit", localStorageSaleUnit);
            localStorage.setItem("localStorageProductCode", localStorageProductCode);
            localStorage.setItem("localStorageProductDiscount", localStorageProductDiscount);
            localStorage.setItem("localStorageTaxRate", localStorageTaxRate);
            localStorage.setItem("localStorageTaxName", localStorageTaxName);
            localStorage.setItem("localStorageTaxMethod", localStorageTaxMethod);
            localStorage.setItem("localStorageTempUnitName", localStorageTempUnitName);
            localStorage.setItem("localStorageSaleUnitOperator", localStorageSaleUnitOperator);
            localStorage.setItem("localStorageSaleUnitOperationValue", localStorageSaleUnitOperationValue);
            localStorage.setItem("localStorageNetUnitPrice", localStorageNetUnitPrice);
            localStorage.setItem("localStorageTaxValue", localStorageTaxValue);
            localStorage.setItem("localStorageSubTotalUnit", localStorageSubTotalUnit);
            localStorage.setItem("localStorageSubTotal", localStorageSubTotal);

            $(this).closest("tr").remove();
            localStorage.setItem("tbody-id", $("table.order-list tbody").html());
            calculateTotal();
        });

        //Edit product
        $("table.order-list").on("click", ".edit-product", function () {
            rowindex = $(this).closest('tr').index();
            edit();
        });

        //Update product
        $('button[name="update_btn"]').on("click", function () {
            if (is_imei[rowindex]) {
                var imeiNumbers = $("#editModal input[name=imei_numbers]").val();
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.imei-number').val(imeiNumbers);
            }

            var edit_discount = $('input[name="edit_discount"]').val();
            var edit_qty = $('input[name="edit_qty"]').val();
            var edit_unit_price = $('input[name="edit_unit_price"]').val();

            if (parseFloat(edit_discount) > parseFloat(edit_unit_price)) {
                alert('Invalid Discount Input!');
                return;
            }

            if (edit_qty < 1) {
                $('input[name="edit_qty"]').val(1);
                edit_qty = 1;
                alert("Quantity can't be less than 1");
            }

            var tax_rate_all = <?php echo json_encode($tax_rate_all) ?>;

            tax_rate[rowindex] = localStorageTaxRate[rowindex] = parseFloat(tax_rate_all[$('select[name="edit_tax_rate"]').val()]);
            tax_name[rowindex] = localStorageTaxName[rowindex] = $('select[name="edit_tax_rate"] option:selected').text();

            product_discount[rowindex] = $('input[name="edit_discount"]').val();
            if (product_type[pos] == 'standard') {
                var row_unit_operator = unit_operator[rowindex].slice(0, unit_operator[rowindex].indexOf(","));
                var row_unit_operation_value = unit_operation_value[rowindex].slice(0, unit_operation_value[rowindex].indexOf(","));
                if (row_unit_operator == '*') {
                    product_price[rowindex] = $('input[name="edit_unit_price"]').val() / row_unit_operation_value;
                } else {
                    product_price[rowindex] = $('input[name="edit_unit_price"]').val() * row_unit_operation_value;
                }
                var position = $('select[name="edit_unit"]').val();
                var temp_operator = temp_unit_operator[position];
                var temp_operation_value = temp_unit_operation_value[position];
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.sale-unit').val(temp_unit_name[position]);
                temp_unit_name.splice(position, 1);
                temp_unit_operator.splice(position, 1);
                temp_unit_operation_value.splice(position, 1);

                temp_unit_name.unshift($('select[name="edit_unit"] option:selected').text());
                temp_unit_operator.unshift(temp_operator);
                temp_unit_operation_value.unshift(temp_operation_value);

                unit_name[rowindex] = localStorageTempUnitName[rowindex] = temp_unit_name.toString() + ',';
                unit_operator[rowindex] = localStorageSaleUnitOperator[rowindex] = temp_unit_operator.toString() + ',';
                unit_operation_value[rowindex] = localStorageSaleUnitOperationValue[rowindex] = temp_unit_operation_value.toString() + ',';

                localStorage.setItem("localStorageTaxRate", localStorageTaxRate);
                localStorage.setItem("localStorageTaxName", localStorageTaxName);
                localStorage.setItem("localStorageTempUnitName", localStorageTempUnitName);
                localStorage.setItem("localStorageSaleUnitOperator", localStorageSaleUnitOperator);
                localStorage.setItem("localStorageSaleUnitOperationValue", localStorageSaleUnitOperationValue);
            }
            else {
                product_price[rowindex] = $('input[name="edit_unit_price"]').val();
            }
            checkQuantity(edit_qty, false);
        });

        $('button[name="order_discount_btn"]').on("click", function () {
            global_discount_percentage = parseFloat($('input[name="order_discount"]').val()) || 0;
            applyGlobalDiscount();
            calculateGrandTotal();
        });

        function applyGlobalDiscount() {
            var rowcount = $('table.order-list tbody tr:last').index();
            if (rowcount >= 0) {
                for(var i=0; i <= rowcount; i++) {
                    var unit_price = parseFloat($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.product_price').val());
                    product_discount[i] = (unit_price * (global_discount_percentage / 100)).toFixed(2);
                    
                    rowindex = i;
                    var quantity = parseFloat($('table.order-list tbody tr:nth-child(' + (i + 1) + ')').find('.qty').val());
                    calculateRowProductData(quantity);
                }
            }
        }

        $('button[name="shipping_cost_btn"]').on("click", function () {
            calculateGrandTotal();
        });

        $('button[name="order_tax_btn"]').on("click", function () {
            calculateGrandTotal();
        });

        $(".coupon-check").on("click", function () {
            couponDiscount();
        });

        $(".payment-btn").on("click", function () {
            var audio = $("#mysoundclip2")[0];
            audio.play();
            $('input[name="paid_amount"]').val($("#grand-total").text());
            $('input[name="paying_amount"]').val($("#grand-total").text());
            $('.qc').data('initial', 1);
        });

        $("#draft-btn").on("click", function () {
            var audio = $("#mysoundclip2")[0];
            audio.play();
            $('input[name="sale_status"]').val(3);
            $('input[name="paying_amount"]').prop('required', false);
            $('input[name="paid_amount"]').prop('required', false);
            var rownumber = $('table.order-list tbody tr:last').index();
            if (rownumber < 0) {
                alert("Please insert product to order table!")
            }
            else
                $('.payment-form').submit();
        });

        $("#submit-btn").on("click", function () {
            $('.payment-form').submit();
        });

        var payment_row_id = 0;

        function renderPaymentSection(row_id, method_id = null) {
            var grand_total = parseFloat($('#grand-total').text());
            var total_paid = 0;
            $('.paying_amount').each(function() {
                if($(this).val())
                    total_paid += parseFloat($(this).val());
            });
            var remaining = (grand_total - total_paid).toFixed(2);
            if(remaining < 0) remaining = 0;

            var currentMethodId = method_id || 1;
            var defaultAccountId = '{{ optional($lims_account_list->where('is_default', true)->first())->id ?? 0 }}';
            var currentAccountId = (currentMethodId == '8') ? '4' : defaultAccountId;

            var html = `
                <div class="payment-card" data-row-id="${row_id}">
                    <div class="card-header">
                        <h6><i class="dripicons-card mr-2 text-primary"></i> Payment Method ${row_id + 1}</h6>
                        ${row_id > 0 ? `<button type="button" class="btn btn-link text-danger p-0 remove-payment-btn" title="Remove method"><i class="dripicons-trash"></i></button>` : ''}
                    </div>
                    <div class="row">
                        <div class="col-md-4 custom-field-group">
                            <label>Received Amount *</label>
                            <input type="number" name="received_amount[]" class="form-control received_amount" value="${remaining}" required step="any">
                        </div>
                        <div class="col-md-4 custom-field-group">
                            <label>Paying Amount *</label>
                            <input type="number" name="paying_amount[]" class="form-control paying_amount" value="${remaining}" required step="any">
                        </div>
                        <div class="col-md-4 text-center">
                            <div class="p-2 border rounded bg-light mt-4">
                                <strong class="change-label small text-muted">Change:</strong>
                                <div class="change-text font-weight-bold h5 mb-0 text-dark">0.00</div>
                            </div>
                        </div>
                        <div class="col-md-6 mt-3 custom-field-group">
                            <label>Payment Mode</label>
                            <select name="paid_by_id_select[]" class="form-control selectpicker paid_by_id_select">
                                <option value="1" ${currentMethodId == 1 ? 'selected' : ''}>Cash</option>
                                <option value="8" ${currentMethodId == 8 ? 'selected' : ''}>UPI</option>
                                <option value="2" ${currentMethodId == 2 ? 'selected' : ''}>Gift Card</option>
                                <option value="3" ${currentMethodId == 3 ? 'selected' : ''}>Credit Card</option>
                                <option value="4" ${currentMethodId == 4 ? 'selected' : ''}>Cheque</option>
                                <option value="5" ${currentMethodId == 5 ? 'selected' : ''}>Paypal</option>
                                <option value="6" ${currentMethodId == 6 ? 'selected' : ''}>Deposit</option>
                                @if($lims_reward_point_setting_data->is_active)
                                    <option value="7" ${currentMethodId == 7 ? 'selected' : ''}>Points</option>
                                @endif
                            </select>
                        </div>
                        <div class="col-md-6 mt-3 custom-field-group">
                            <label>Account</label>
                            <select name="account_id_select[]" class="form-control selectpicker account_id_select">
                                @foreach ($lims_account_list as $account)
                                    <option value="{{ $account->id }}" ${currentAccountId == '{{$account->id}}' ? 'selected' : ''}>{{ $account->name }} [{{ $account->account_no }}]</option>
                                @endforeach
                            </select>
                        </div>
                        <div class="col-md-12 mt-3 payment-proof-section custom-field-group">
                            <label><i class="dripicons-camera mr-1"></i> Payment Evidence (Optional)</label>
                            <input type="file" name="payment_proof[]" class="form-control">
                        </div>

                        <!-- Payment Specific Fields -->
                        <div class="form-group col-md-12 mt-3 card-element-container" style="display:none;">
                            <div class="card-element form-control"></div>
                            <div class="card-errors" role="alert"></div>
                            <input type="hidden" name="stripeToken[]">
                        </div>
                        <div class="form-group col-md-12 mt-3 gift-card-section custom-field-group" style="display:none;">
                            <label>Gift Card Instance *</label>
                            <select name="gift_card_id_select[]" class="selectpicker form-control gift_card_id_select" data-live-search="true" title="Search cards..."></select>
                            <input type="hidden" name="gift_card_id[]">
                        </div>
                        <div class="form-group col-md-12 mt-3 cheque-section custom-field-group" style="display:none;">
                            <label>Cheque Record Number *</label>
                            <input type="text" name="cheque_no[]" class="form-control" placeholder="Enter cheque serial...">
                        </div>
                        <div class="form-group col-md-12 mt-3 custom-field-group">
                            <label>Internal Note for this Method</label>
                            <textarea name="payment_note[]" rows="2" class="form-control" placeholder="Additional details..."></textarea>
                        </div>
                    </div>
                </div>
            `;

            $('#payment-section-container').append(html);
            $('.selectpicker').selectpicker('refresh');
            updateAddMoreButton();
        }

        function updateAddMoreButton() {
            var grand_total = parseFloat($('#grand-total').text());
            var total_paid = 0;
            $('.paying_amount').each(function() {
                if($(this).val())
                    total_paid += parseFloat($(this).val());
            });
            if (total_paid < grand_total) {
                $('#add-more-payment-container').show();
            } else {
                $('#add-more-payment-container').hide();
            }
        }

        $(document).on('click', '#add-more-payment-btn', function() {
            payment_row_id++;
            renderPaymentSection(payment_row_id);
            // Trigger calculation when a new row is added (it might default to some remaining balance)
            calculatePOSSummary();
        });

        $(document).on('click', '.remove-payment-btn', function() {
            $(this).closest('.payment-card').remove();
            updateAddMoreButton();
            updateOverallCalculations();
        });

        function handlePaymentRowChange($card) {
            var received = parseFloat($card.find('.received_amount').val()) || 0;
            var rawPaying = $card.find('.paying_amount').val();
            var paying = parseFloat(rawPaying) || 0;
            var grand_total = parseFloat($('#finalize_total_amount').val()) || parseFloat($('#grand-total').text()) || 0;

            // 4. Field-Level Validation
            if (paying > received) {
                $card.find('.change-text').text('Error: Paying amount cannot exceed received amount').css('color', 'red');
                alert("Paying amount cannot exceed received amount");
                // Block input: reduce paying to received if exceeded
                paying = received;
                $card.find('.paying_amount').val(paying.toFixed(2));
            }
            
            var total_paying_all = 0;
            $('.payment-card').each(function() {
                if ($(this)[0] !== $card[0]) {
                    total_paying_all += parseFloat($(this).find('.paying_amount').val()) || 0;
                }
            });
            total_paying_all += paying;

            // 3. Total Payment Validation
            if (total_paying_all > grand_total) {
                alert("Total payment cannot exceed billing amount");
                // Block input: reduce paying to the exact remainder
                var allowed = grand_total - (total_paying_all - paying);
                paying = allowed;
                $card.find('.paying_amount').val(paying.toFixed(2));
                total_paying_all = grand_total;
            }

            var change = (received - paying);
            var p_type = $('#finalize_payment_type').val();
            
            if (p_type === 'Advance') {
                $card.find('.change-label').text('Balance Due: ');
            } else {
                $card.find('.change-label').text('Change: ');
            }
            $card.find('.change-text').text(change.toFixed(2)).css('color', '');

            var $nextCard = $card.next('.payment-card');
            var p_type = $('#finalize_payment_type').val();
            
            if (p_type === 'Multiple') {
                // 1. Payment 1 received is set by the finalize type change event, see below.
                // 2 & 5: Next Payments auto received, and Stop Condition
                if (change > 0 && paying > 0 && total_paying_all < grand_total) {
                    if ($nextCard.length === 0) {
                        $('#add-more-payment-btn').click();
                        $nextCard = $card.next('.payment-card');
                        // 2. Next payment received_amount = previous payment change (read only)
                        $nextCard.find('.received_amount').prop('readonly', true);
                        $nextCard.find('.paying_amount').val(''); // Wait for user input
                    }
                    
                    if ($nextCard.length > 0) {
                        if (parseFloat($nextCard.find('.received_amount').val()) !== parseFloat(change.toFixed(2))) {
                             $nextCard.find('.received_amount').val(change.toFixed(2));
                             handlePaymentRowChange($nextCard);
                        }
                    }
                } else if (change <= 0 || total_paying_all >= grand_total) {
                    // 6. Edge Case Handling
                    $card.nextAll('.payment-card').remove();
                }
            }

            updateAddMoreButton();
            updateOverallCalculations();
        }

        $(document).on('input', '.received_amount, .paying_amount', function() {
            var $card = $(this).closest('.payment-card');
            handlePaymentRowChange($card);
        });

        function updateOverallCalculations() {
            // Updated in UI if needed, otherwise just for button visibility
            calculatePOSSummary();
        }

        $(document).on('change', '.paid_by_id_select', function() {
            var id = $(this).val();
            var $card = $(this).closest('.payment-card');
            
            $card.find('.card-element-container, .gift-card-section, .cheque-section').hide();
            $card.find('input[name="cheque_no[]"]').attr('required', false);

            if (id == 2) { // Gift Card
                $card.find('.gift-card-section').show();
                fetchGiftCards($card);
            } else if (id == 3) { // Card
                $card.find('.card-element-container').show();
                initStripe($card);
            } else if (id == 4) { // Cheque
                $card.find('.cheque-section').show();
                $card.find('input[name="cheque_no[]"]').attr('required', true);
            }
            
            // Account mapping logic
            var $accountDropdown = $card.find('.account_id_select');
            var defaultAccountId = '{{ optional($lims_account_list->where('is_default', true)->first())->id ?? 0 }}';
            
            if (id == '8') { // UPI
                $accountDropdown.val('4'); 
            } else if (id == '1') { // Cash
                $accountDropdown.val(defaultAccountId);
            }
            $accountDropdown.selectpicker('refresh');
        });

        $(document).on('change', '.account_id_select', function() {
            $(this).closest('.payment-card').find('input[name="account_id[]"]').val($(this).val());
        });

        function fetchGiftCards($card) {
            $.ajax({
                url: 'sales/get_gift_card',
                type: "GET",
                dataType: "json",
                success: function (data) {
                    var $select = $card.find('.gift_card_id_select');
                    $select.empty();
                    $.each(data, function (index) {
                        gift_card_amount[data[index]['id']] = data[index]['amount'];
                        gift_card_expense[data[index]['id']] = data[index]['expense'];
                        $select.append('<option value="' + data[index]['id'] + '">' + data[index]['card_no'] + '</option>');
                    });
                    $select.selectpicker('refresh');
                }
            });
        }

        function initStripe($card) {
            // Stripe initialization if not already loaded or for each card
            if (typeof Stripe === 'undefined') {
                $.getScript("public/vendor/stripe/checkout.js");
            }
        }

        $("#cash-btn, #upi-btn, #credit-card-btn, #cheque-btn, #paypal-btn, #deposit-btn, #point-btn, #gift-card-btn").off('click').on("click", function () {
            // Initialize the Billing Summary
            var grand_total = parseFloat($('#grand-total').text());
            var tax = parseFloat($('input[name="order_tax"]').val()) || 0;
             
            $('#finalize_billing_amount').val(grand_total.toFixed(2));
            $('#finalize_discount').val(global_discount_percentage);
            $('#finalize_tax').val(tax.toFixed(2));
            $('#finalize_total_amount').val(grand_total.toFixed(2));
            
            $('#finalize_payment_type').val('Full');
            
            $('#payment-section-container').empty();
            payment_row_id = 0;

            var methodId = 1;
            if (this.id == 'upi-btn') methodId = 8;
            else if (this.id == 'credit-card-btn') methodId = 3;
            else if (this.id == 'cheque-btn') methodId = 4;
            else if (this.id == 'paypal-btn') methodId = 5;
            else if (this.id == 'deposit-btn') methodId = 6;
            else if (this.id == 'point-btn') methodId = 7;
            else if (this.id == 'gift-card-btn') methodId = 2;

            renderPaymentSection(payment_row_id, methodId);

            $('#finalize_payment_type').trigger('change');
            calculatePOSSummary();
            
            var $firstCard = $('#payment-section-container .payment-card').first();
            $firstCard.find('.selectpicker').selectpicker('refresh');
            // Trigger change once to ensure any conditional fields (cheque, etc) show up
            $firstCard.find('.paid_by_id_select').trigger('change');
        });

        function change(paying_amount, paid_amount) {
            // This function is still used by Quick Cash if still exists, but we use event handlers now
            // Keeping for compatibility or specific calls
        }

        function confirmDelete() {
            if (confirm("Are you sure want to delete?")) {
                return true;
            }
            return false;
        }

        function productSearch(data) {
            $.ajax({
                type: 'GET',
                url: 'sales/lims_product_search',
                data: {
                    data: data
                },
                success: function (data) {
                    var flag = 1;
                    $(".product-code").each(function (i) {
                        if ($(this).val() == data[1]) {
                            rowindex = i;
                            var pre_qty = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ') .qty').val();
                            if (pre_qty)
                                var qty = parseFloat(pre_qty) + 1;
                            else
                                var qty = 1;
                            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ') .qty').val(qty);
                            flag = 0;
                            checkQuantity(String(qty), true);
                            flag = 0;
                            localStorage.setItem("tbody-id", $("table.order-list tbody").html());
                        }
                    });
                    $("input[name='product_code_name']").val('');
                    if (flag) {
                        addNewProduct(data);
                    }
                }
            });
        }

        function addNewProduct(data) {
            var newRow = $("<tr>");
            var cols = '';
            temp_unit_name = (data[6]).split(',');
            pos = product_code.indexOf(data[1]);
            cols += '<td class="col-sm-3 product-title" style="word-break: break-word; overflow-wrap: break-word; white-space: normal;"><button type="button" class="edit-product btn btn-link" style="display: block; width: 100%; text-align: left; word-break: break-word; white-space: normal;" data-toggle="modal" data-target="#editModal"><strong style="display: block; width: 100%; word-break: break-word; overflow-wrap: break-word; white-space: normal;">' + data[0] + '</strong></button><br>' + data[1] + '<p>In Stock: <span class="in-stock"></span></p></td>';
            if (data[12]) {
                /*cols += '<td class="col-sm-2"><input type="text" class="form-control batch-no" value="'+batch_no[pos]+'" required/> <input type="hidden" class="product-batch-id" name="product_batch_id[]" value="'+product_batch_id[pos]+'"/> </td>';*/
            }
            else {
                /*cols += '<td class="col-sm-2"><input type="text" class="form-control batch-no" disabled/> <input type="hidden" class="product-batch-id" name="product_batch_id[]"/> </td>';*/
            }
            cols += '<td class="col-sm-2 product-price"></td>';
            cols += '<td class="col-sm-3"><div class="input-group"><span class="input-group-btn"><button type="button" class="btn btn-default minus"><span class="dripicons-minus"></span></button></span><input type="text" name="qty[]" class="form-control qty numkey input-number" step="any" required><span class="input-group-btn"><button type="button" class="btn btn-default plus"><span class="dripicons-plus"></span></button></span></div></td>';
            cols += '<td class="col-sm-2 sub-total"></td>';
            cols += '<td class="col-sm-1"><button type="button" class="ibtnDel btn btn-danger btn-sm"><i class="dripicons-cross"></i></button></td>';
            cols += '<input type="hidden" class="product-code" name="product_code[]" value="' + data[1] + '"/>';
            cols += '<input type="hidden" class="product-id" name="product_id[]" value="' + data[9] + '"/>';
            cols += '<input type="hidden" class="product_price" />';
            cols += '<input type="hidden" class="sale-unit" name="sale_unit[]" value="' + temp_unit_name[0] + '"/>';
            cols += '<input type="hidden" class="net_unit_price" name="net_unit_price[]" />';
            cols += '<input type="hidden" class="discount-value" name="discount[]" />';
            cols += '<input type="hidden" class="tax-rate" name="tax_rate[]" value="' + data[3] + '"/>';
            cols += '<input type="hidden" class="tax-value" name="tax[]" />';
            cols += '<input type="hidden" class="tax-name" value="' + data[4] + '" />';
            cols += '<input type="hidden" class="tax-method" value="' + data[5] + '" />';
            cols += '<input type="hidden" class="sale-unit-operator" value="' + data[7] + '" />';
            cols += '<input type="hidden" class="sale-unit-operation-value" value="' + data[8] + '" />';
            cols += '<input type="hidden" class="subtotal-value" name="subtotal[]" />';
            cols += '<input type="hidden" class="imei-number" name="imei_number[]" />';

            newRow.append(cols);
            if (keyboard_active == 1) {
                $("table.order-list tbody").prepend(newRow).find('.qty').keyboard({
                    usePreview: false, layout: 'custom', display: { 'accept': '&#10004;', 'cancel': '&#10006;' }, customLayout: {
                        'normal': ['1 2 3', '4 5 6', '7 8 9', '0 {dec} {bksp}', '{clear} {cancel} {accept}']
                    }, restrictInput: true, preventPaste: true, autoAccept: true, css: { container: 'center-block dropdown-menu', buttonDefault: 'btn btn-default', buttonHover: 'btn-primary', buttonAction: 'active', buttonDisabled: 'disabled' },
                });
            }
            else
                $("table.order-list tbody").prepend(newRow);

            rowindex = newRow.index();

            if (!data[11] && product_warehouse_price[pos]) {
                product_price.splice(rowindex, 0, parseFloat(product_warehouse_price[pos] * currency['exchange_rate']) + parseFloat(product_warehouse_price[pos] * currency['exchange_rate'] * customer_group_rate));
            }
            else {
                product_price.splice(rowindex, 0, parseFloat(data[2] * currency['exchange_rate']) + parseFloat(data[2] * currency['exchange_rate'] * customer_group_rate));
            }
            product_original_price.splice(rowindex, 0, product_price[rowindex]);
            var initial_discount = (product_price[rowindex] * (global_discount_percentage / 100)).toFixed(2);
            product_discount.splice(rowindex, 0, initial_discount);
            tax_rate.splice(rowindex, 0, parseFloat(data[3]));
            tax_name.splice(rowindex, 0, data[4]);
            tax_method.splice(rowindex, 0, data[5]);
            unit_name.splice(rowindex, 0, data[6]);
            unit_operator.splice(rowindex, 0, data[7]);
            unit_operation_value.splice(rowindex, 0, data[8]);
            is_imei.splice(rowindex, 0, data[13]);
            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.qty').val(1);
            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.product_price').val(product_price[rowindex]);
            localStorageQty.splice(rowindex, 0, 1);
            localStorageProductId.splice(rowindex, 0, data[9]);
            localStorageProductCode.splice(rowindex, 0, data[1]);
            localStorageSaleUnit.splice(rowindex, 0, temp_unit_name[0]);
            localStorageProductDiscount.splice(rowindex, 0, product_discount[rowindex]);
            localStorageTaxRate.splice(rowindex, 0, tax_rate[rowindex].toFixed(2));
            localStorageTaxName.splice(rowindex, 0, data[4]);
            localStorageTaxMethod.splice(rowindex, 0, data[5]);
            localStorageTempUnitName.splice(rowindex, 0, data[6]);
            localStorageSaleUnitOperator.splice(rowindex, 0, data[7]);
            localStorageSaleUnitOperationValue.splice(rowindex, 0, data[8]);
            //put some dummy value
            localStorageNetUnitPrice.splice(rowindex, 0, '0.00');
            localStorageTaxValue.splice(rowindex, 0, '0.00');
            localStorageSubTotalUnit.splice(rowindex, 0, '0.00');
            localStorageSubTotal.splice(rowindex, 0, '0.00');

            localStorage.setItem("localStorageProductId", localStorageProductId);
            localStorage.setItem("localStorageSaleUnit", localStorageSaleUnit);
            localStorage.setItem("localStorageProductCode", localStorageProductCode);
            localStorage.setItem("localStorageTaxName", localStorageTaxName);
            localStorage.setItem("localStorageTaxMethod", localStorageTaxMethod);
            localStorage.setItem("localStorageTempUnitName", localStorageTempUnitName);
            localStorage.setItem("localStorageSaleUnitOperator", localStorageSaleUnitOperator);
            localStorage.setItem("localStorageSaleUnitOperationValue", localStorageSaleUnitOperationValue);
            checkQuantity(1, true);
            localStorage.setItem("tbody-id", $("table.order-list tbody").html());
            if (data[13]) {
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.edit-product').click();
            }
        }

        function edit() {
            $(".imei-section").remove();
            if (is_imei[rowindex]) {
                var imeiNumbers = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.imei-number').val();

                htmlText = '<div class="col-md-12 form-group imei-section"><label>IMEI or Serial Numbers</label><input type="text" name="imei_numbers" value="' + imeiNumbers + '" class="form-control imei_number" placeholder="Type imei or serial numbers and separate them by comma. Example:1001,2001" step="any"></div>';
                $("#editModal .modal-element").append(htmlText);
            }

            var row_product_name_code = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('td:nth-child(1)').text();
            $('#modal_header').text(row_product_name_code);

            var qty = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.qty').val();
            $('input[name="edit_qty"]').val(qty);

            $('input[name="edit_discount"]').val(parseFloat(product_discount[rowindex]).toFixed(2));

            var tax_name_all = <?php echo json_encode($tax_name_all) ?>;
            pos = tax_name_all.indexOf(tax_name[rowindex]);
            $('select[name="edit_tax_rate"]').val(pos);

            var row_product_code = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.product-code').val();
            pos = product_code.indexOf(row_product_code);
            if (product_type[pos] == 'standard') {
                unitConversion();
                temp_unit_name = (unit_name[rowindex]).split(',');
                temp_unit_name.pop();
                temp_unit_operator = (unit_operator[rowindex]).split(',');
                temp_unit_operator.pop();
                temp_unit_operation_value = (unit_operation_value[rowindex]).split(',');
                temp_unit_operation_value.pop();
                $('select[name="edit_unit"]').empty();
                $.each(temp_unit_name, function (key, value) {
                    $('select[name="edit_unit"]').append('<option value="' + key + '">' + value + '</option>');
                });
                $("#edit_unit").show();
            }
            else {
                row_product_price = product_price[rowindex];
                $("#edit_unit").hide();
            }
            $('input[name="edit_unit_price"]').val(row_product_price.toFixed(2));
            $('.selectpicker').selectpicker('refresh');
        }

        function couponDiscount() {
            var rownumber = $('table.order-list tbody tr:last').index();
            if (rownumber < 0) {
                alert("Please insert product to order table!")
            }
            else if ($("#coupon-code").val() != '') {
                valid = 0;
                $.each(coupon_list, function (key, value) {
                    if ($("#coupon-code").val() == value['code']) {
                        valid = 1;
                        todyDate = <?php echo json_encode(date('Y-m-d'))?>;
                        if (parseFloat(value['quantity']) <= parseFloat(value['used']))
                            alert('This Coupon is no longer available');
                        else if (todyDate > value['expired_date'])
                            alert('This Coupon has expired!');
                        else if (value['type'] == 'fixed') {
                            if (parseFloat($('input[name="grand_total"]').val()) >= value['minimum_amount']) {
                                $('input[name="grand_total"]').val($('input[name="grand_total"]').val() - value['amount']);
                                $('#grand-total').text(parseFloat($('input[name="grand_total"]').val()).toFixed(2));
                                if (!$('input[name="coupon_active"]').val())
                                    alert('Congratulation! You got ' + value['amount'] + ' ' + currency + ' discount');
                                $(".coupon-check").prop("disabled", true);
                                $("#coupon-code").prop("disabled", true);
                                $('input[name="coupon_active"]').val(1);
                                $("#coupon-modal").modal('hide');
                                $('input[name="coupon_id"]').val(value['id']);
                                $('input[name="coupon_discount"]').val(value['amount']);
                                $('#coupon-text').text(parseFloat(value['amount']).toFixed(2));
                            }
                            else
                                alert('Grand Total is not sufficient for discount! Required ' + value['minimum_amount'] + ' ' + currency);
                        }
                        else {
                            var grand_total = $('input[name="grand_total"]').val();
                            var coupon_discount = grand_total * (value['amount'] / 100);
                            grand_total = grand_total - coupon_discount;
                            $('input[name="grand_total"]').val(grand_total);
                            $('#grand-total').text(parseFloat(grand_total).toFixed(2));
                            if (!$('input[name="coupon_active"]').val())
                                alert('Congratulation! You got ' + value['amount'] + '% discount');
                            $(".coupon-check").prop("disabled", true);
                            $("#coupon-code").prop("disabled", true);
                            $('input[name="coupon_active"]').val(1);
                            $("#coupon-modal").modal('hide');
                            $('input[name="coupon_id"]').val(value['id']);
                            $('input[name="coupon_discount"]').val(coupon_discount);
                            $('#coupon-text').text(parseFloat(coupon_discount).toFixed(2));
                        }
                    }
                });
                if (!valid)
                    alert('Invalid coupon code!');
            }
        }

        function checkQuantity(sale_qty, flag) {
            var row_product_code = $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.product-code').val();
            pos = product_code.indexOf(row_product_code);
            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.in-stock').text(product_qty[pos]);
            localStorageQty[rowindex] = sale_qty;
            localStorage.setItem("localStorageQty", localStorageQty);
            if (product_type[pos] == 'standard') {
                var operator = unit_operator[rowindex].split(',');
                var operation_value = unit_operation_value[rowindex].split(',');
                if (operator[0] == '*')
                    total_qty = sale_qty * operation_value[0];
                else if (operator[0] == '/')
                    total_qty = sale_qty / operation_value[0];
                if (total_qty > parseFloat(product_qty[pos])) {
                    alert('Quantity exceeds stock quantity!');
                    if (flag) {
                        sale_qty = sale_qty.substring(0, sale_qty.length - 1);
                        $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.qty').val(sale_qty);
                        localStorageQty[rowindex] = sale_qty;
                        localStorage.setItem("localStorageQty", localStorageQty);
                        checkQuantity(sale_qty, true);
                    } else {
                        localStorageQty[rowindex] = sale_qty;
                        localStorage.setItem("localStorageQty", localStorageQty);
                        edit();
                        return;
                    }
                }
            }
            else if (product_type[pos] == 'combo') {
                child_id = product_list[pos].split(',');
                child_qty = qty_list[pos].split(',');
                $(child_id).each(function (index) {
                    var position = product_id.indexOf(parseInt(child_id[index]));
                    if (parseFloat(sale_qty * child_qty[index]) > product_qty[position]) {
                        alert('Quantity exceeds stock quantity!');
                        if (flag) {
                            sale_qty = sale_qty.substring(0, sale_qty.length - 1);
                            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.qty').val(sale_qty);
                        }
                        else {
                            edit();
                            flag = true;
                            return false;
                        }
                    }
                });
            }

            if (!flag) {
                $('#editModal').modal('hide');
                $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.qty').val(sale_qty);
            }
            calculateRowProductData(sale_qty);

        }

        function unitConversion() {
            var row_unit_operator = unit_operator[rowindex].slice(0, unit_operator[rowindex].indexOf(","));
            var row_unit_operation_value = unit_operation_value[rowindex].slice(0, unit_operation_value[rowindex].indexOf(","));

            if (row_unit_operator == '*') {
                row_product_price = product_price[rowindex] * row_unit_operation_value;
            } else {
                row_product_price = product_price[rowindex] / row_unit_operation_value;
            }
        }

        function calculateRowProductData(quantity) {
            if (product_type[pos] == 'standard')
                unitConversion();
            else
                row_product_price = product_price[rowindex];

            if (tax_method[rowindex] == 1) {
                var net_unit_price = row_product_price - product_discount[rowindex];
                var tax = net_unit_price * quantity * (tax_rate[rowindex] / 100);
                var sub_total = (net_unit_price * quantity) + tax;

                if (parseFloat(quantity))
                    var sub_total_unit = sub_total / quantity;
                else
                    var sub_total_unit = sub_total;
            }
            else {
                var sub_total_unit = row_product_price - product_discount[rowindex];
                var net_unit_price = (100 / (100 + tax_rate[rowindex])) * sub_total_unit;
                var tax = (sub_total_unit - net_unit_price) * quantity;
                var sub_total = sub_total_unit * quantity;
            }

            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.discount-value').val((product_discount[rowindex] * quantity).toFixed(2));
            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.tax-rate').val(tax_rate[rowindex].toFixed(2));
            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.net_unit_price').val(net_unit_price.toFixed(2));
            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.tax-value').val(tax.toFixed(2));
            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.product-price').text(sub_total_unit.toFixed(2));
            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.sub-total').text(sub_total.toFixed(2));
            $('table.order-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.subtotal-value').val(sub_total.toFixed(2));

            localStorageProductDiscount.splice(rowindex, 1, (product_discount[rowindex] * quantity).toFixed(2));
            localStorageTaxRate.splice(rowindex, 1, tax_rate[rowindex].toFixed(2));
            localStorageNetUnitPrice.splice(rowindex, 1, net_unit_price.toFixed(2));
            localStorageTaxValue.splice(rowindex, 1, tax.toFixed(2));
            localStorageSubTotalUnit.splice(rowindex, 1, sub_total_unit.toFixed(2));
            localStorageSubTotal.splice(rowindex, 1, sub_total.toFixed(2));
            console.log(localStorageNetUnitPrice);
            localStorage.setItem("localStorageProductDiscount", localStorageProductDiscount);
            localStorage.setItem("localStorageTaxRate", localStorageTaxRate);
            localStorage.setItem("localStorageNetUnitPrice", localStorageNetUnitPrice);
            localStorage.setItem("localStorageTaxValue", localStorageTaxValue);
            localStorage.setItem("localStorageSubTotalUnit", localStorageSubTotalUnit);
            localStorage.setItem("localStorageSubTotal", localStorageSubTotal);

            calculateTotal();
        }

        function calculateTotal() {
            //Sum of quantity
            var total_qty = 0;
            $("table.order-list tbody .qty").each(function (index) {
                if ($(this).val() == '') {
                    total_qty += 0;
                } else {
                    total_qty += parseFloat($(this).val());
                }
            });
            $('input[name="total_qty"]').val(total_qty);

            //Sum of discount
            var total_discount = 0;
            $("table.order-list tbody .discount-value").each(function () {
                total_discount += parseFloat($(this).val());
            });

            $('input[name="total_discount"]').val(total_discount.toFixed(2));

            //Sum of tax
            var total_tax = 0;
            $(".tax-value").each(function () {
                total_tax += parseFloat($(this).val());
            });

            $('input[name="total_tax"]').val(total_tax.toFixed(2));

            //Sum of subtotal
            var total = 0;
            $(".sub-total").each(function () {
                total += parseFloat($(this).text());
            });
            $('input[name="total_price"]').val(total.toFixed(2));

            calculateGrandTotal();
        }

        function calculateGrandTotal() {
            var item = $('table.order-list tbody tr:last').index();
            var total_qty = parseFloat($('input[name="total_qty"]').val());
            var subtotal = parseFloat($('input[name="total_price"]').val());
            var order_tax = parseFloat($('select[name="order_tax_rate_select"]').val());
            //alert(order_tax);
            localStorage.setItem("order-tax-rate-select", order_tax);
            var order_discount = parseFloat($('input[name="order_discount"]').val());
            if (!order_discount)
                order_discount = 0.00;
            $("#discount").text(order_discount.toFixed(2));

            var shipping_cost = parseFloat($('input[name="shipping_cost"]').val());
            if (!shipping_cost)
                shipping_cost = 0.00;

            item = ++item + '(' + total_qty + ')';
            order_tax = (subtotal) * (order_tax / 100);
            var grand_total = (subtotal + order_tax + shipping_cost);
            $('input[name="grand_total"]').val(grand_total.toFixed(2));

            couponDiscount();
            var coupon_discount = parseFloat($('input[name="coupon_discount"]').val());
            if (!coupon_discount)
                coupon_discount = 0.00;
            grand_total -= coupon_discount;

            $('#item').text(item);
            $('input[name="item"]').val($('table.order-list tbody tr:last').index() + 1);
            $('#subtotal').text(subtotal.toFixed(2));
            $('#tax').text(order_tax.toFixed(2));
            $('input[name="order_tax"]').val(order_tax.toFixed(2));
            $('#shipping-cost').text(shipping_cost.toFixed(2));
            $('#grand-total').text(grand_total.toFixed(2));
            $('input[name="grand_total"]').val(grand_total.toFixed(2));
        }

        $("#total_adjustment_val").on("change", function () {
            var new_grand_total = parseFloat($(this).val());
            var current_grand_total = parseFloat($("#grand-total").text());

            if (isNaN(new_grand_total) || new_grand_total <= 0) {
                return;
            }

            if (current_grand_total > 0) {
                var total_mrp = 0;
                $("table.order-list tbody tr").each(function(index) {
                    var qty = parseFloat($(this).find('.qty').val());
                    total_mrp += product_original_price[index] * qty;
                });

                if (total_mrp > 0) {
                    var discount_percentage = ((total_mrp - new_grand_total) / total_mrp) * 100;
                    
                    if (discount_percentage > role_discount_limit) {
                        alert("You are not permitted to give more than " + role_discount_limit + "% discount!");
                        $(this).val('');
                        return;
                    }
                }

                var ratio = new_grand_total / current_grand_total;

                $("table.order-list tbody tr").each(function (index) {
                    rowindex = index;
                    var current_price = product_price[rowindex];
                    product_price[rowindex] = current_price * ratio;

                    var qty = $(this).find('.qty').val();
                    if (qty) {
                        checkQuantity(qty, true);
                    }
                });

                calculateTotal();
                $(this).val(''); // Clear the input after applying
            }
        });

        $("#reset_to_mrp").on("click", function () {
            if (confirm("Are you sure you want to reset all prices to MRP and remove all discounts?")) {
                // Clear order discount
                $('input[name="order_discount"]').val(0);
                $('#discount').text('0.00');
                
                // Clear total adjustment field
                $('#total_adjustment_val').val('');

                // Reset each row
                $("table.order-list tbody tr").each(function (index) {
                    rowindex = index;
                    // Restore original price
                    product_price[rowindex] = product_original_price[rowindex];
                    // Remove item discount
                    product_discount[rowindex] = 0;

                    var qty = $(this).find('.qty').val();
                    if (qty) {
                        checkQuantity(qty, true);
                    }
                });

                calculateTotal();
            }
        });

        function hide() {
            $(".card-element").hide();
            $(".card-errors").hide();
            $(".cheque").hide();
            $(".gift-card").hide();
            $('input[name="cheque_no"]').attr('required', false);
        }

        function giftCard() {
            $(".gift-card").show();
            $.ajax({
                url: 'sales/get_gift_card',
                type: "GET",
                dataType: "json",
                success: function (data) {
                    $('#add-payment select[name="gift_card_id_select"]').empty();
                    $.each(data, function (index) {
                        gift_card_amount[data[index]['id']] = data[index]['amount'];
                        gift_card_expense[data[index]['id']] = data[index]['expense'];
                        $('#add-payment select[name="gift_card_id_select"]').append('<option value="' + data[index]['id'] + '">' + data[index]['card_no'] + '</option>');
                    });
                    $('.selectpicker').selectpicker('refresh');
                    $('.selectpicker').selectpicker();
                }
            });
            $(".card-element").hide();
            $(".card-errors").hide();
            $(".cheque").hide();
            $('input[name="cheque_no"]').attr('required', false);
        }

        function cheque() {
            $(".cheque").show();
            $('input[name="cheque_no"]').attr('required', true);
            $(".card-element").hide();
            $(".card-errors").hide();
            $(".gift-card").hide();
        }

        function creditCard() {
            $.getScript("public/vendor/stripe/checkout.js");
            $(".card-element").show();
            $(".card-errors").show();
            $(".cheque").hide();
            $(".gift-card").hide();
            $('input[name="cheque_no"]').attr('required', false);
        }

        function deposits() {
            if ($('input[name="paid_amount"]').val() > deposit[$('#customer_id').val()]) {
                alert('Amount exceeds customer deposit! Customer deposit : ' + deposit[$('#customer_id').val()]);
            }
            $('input[name="cheque_no"]').attr('required', false);
            $('#add-payment select[name="gift_card_id_select"]').attr('required', false);
        }

        function pointCalculation() {
            paid_amount = $('input[name=paid_amount]').val();
            required_point = Math.ceil(paid_amount / reward_point_setting['per_point_amount']);
            if (required_point > points[$('#customer_id').val()]) {
                alert('Customer does not have sufficient points. Available points: ' + points[$('#customer_id').val()]);
            }
            else {
                $("input[name=used_points]").val(required_point);
            }
        }

        function cancel(rownumber) {
            while (rownumber >= 0) {
                product_price.pop();
                product_discount.pop();
                tax_rate.pop();
                tax_name.pop();
                tax_method.pop();
                unit_name.pop();
                unit_operator.pop();
                unit_operation_value.pop();
                $('table.order-list tbody tr:last').remove();
                rownumber--;
            }
            $('input[name="shipping_cost"]').val('');
            $('input[name="order_discount"]').val('');
            $('select[name="order_tax_rate_select"]').val(0);
            calculateTotal();
        }

        function confirmCancel() {
            var audio = $("#mysoundclip2")[0];
            audio.play();
            if (confirm("Are you sure want to cancel?")) {
                cancel($('table.order-list tbody tr:last').index());
            }
            return false;
        }

        // --- Unified Payment Calculation Logic ---
        function calculatePOSSummary() {
            // 1. Calculate Base Total Amount
            var billing = parseFloat($('#finalize_billing_amount').val()) || parseFloat($('#grand-total').text()) || 0;
            var tax = parseFloat($('#finalize_tax').val()) || parseFloat($('input[name="order_tax"]').val()) || 0;
            // Discount is now included in individual item prices (billing already reflects it)
            var total = billing;
            if (total < 0) total = 0;
            
            // Sync the finalized total back
            $('#finalize_total_amount').val(total.toFixed(2));

            // 2. Calculate Paid Amount from all active payment cards using paying_amount exactly as requested
            var paid_amount = 0;
            $('.paying_amount').each(function() {
                var paid = parseFloat($(this).val()) || 0;
                paid_amount += paid;
            });

            // 3. Compute Due Amount
            var due_amount = total - paid_amount;
            if (due_amount < 0) due_amount = 0;

            // 4. Determine Status
            var status_text = '';
            var bg_color = '';
            var text_color = '';

            if (paid_amount <= 0) {
                status_text = '🔴 Unpaid';
                bg_color = '#f8d7da';
                text_color = '#721c24';
            } else if (paid_amount < total) {
                status_text = '🟡 Partial';
                bg_color = '#fff3cd';
                text_color = '#856404';
            } else {
                status_text = '🟢 Paid';
                bg_color = '#d4edda';
                text_color = '#155724';
            }

            // 5. Update UI "Payment Details" Section
            $('#payment_done_text').text(paid_amount.toFixed(2));
            $('#finalize_due_amount_text').text(due_amount.toFixed(2));
            $('#finalize_due_amount_val').val(due_amount);

            if (due_amount > 0) {
                $('#finalize_due_amount_text').removeClass('text-success').addClass('text-danger');
            } else {
                $('#finalize_due_amount_text').removeClass('text-danger').addClass('text-success');
            }



            // 7. Sync back hidden fields for backend if needed
            $('input[name="order_discount"]').val(global_discount_percentage);
            $('input[name="order_tax"]').val(tax);

            // 8. Handle Payment Type Auto-Switching
            var $typeSelect = $('#finalize_payment_type');
            var cardCount = $('.payment-card').length;
            if (cardCount > 1) {
                if ($typeSelect.val() !== 'Multiple') {
                   $typeSelect.val('Multiple').prop('disabled', true);
                } else {
                   $typeSelect.prop('disabled', true);
                }
            } else {
                $typeSelect.prop('disabled', false);
                if ($typeSelect.val() === 'Multiple') {
                    $typeSelect.val('Full'); // Default back to Full Payment
                    $typeSelect.trigger('change');
                }
            }
        }

        // Trigger on manual payment entry edits
        $(document).on('input', '.received_amount, .paying_amount', function() {
            calculatePOSSummary();
        });

        
        // Initial check when page loads
        $(document).ready(function() {
            updatePaymentStatusDisplay();
        });


        $(document).on('submit', '.payment-form', function (e) {
            var rownumber = $('table.order-list tbody tr:last').index();
            if (rownumber < 0) {
                alert("Please insert product to order table!")
                e.preventDefault();
                return;
            }

            var total_paying = 0;
            var total_paid = 0;
            var isValid = true;

            $('.payment-card').each(function() {
                var received = parseFloat($(this).find('.received_amount').val()) || 0;
                var paying = parseFloat($(this).find('.paying_amount').val()) || 0;
                
                if (paying > received) {
                    alert('Paying amount (' + paying + ') cannot be bigger than received amount (' + received + ') in one of the payment entries');
                    isValid = false;
                    return false;
                }
                
                total_paying += paying;
                total_paid += received;
            });

            if (!isValid) {
                e.preventDefault();
                return;
            }

            var total_grand = parseFloat($('#finalize_total_amount').val()) || parseFloat($('#grand-total').text()) || 0;
            if (total_paying > (total_grand + 0.01)) { 
                alert('Total paying amount (' + total_paying.toFixed(2) + ') cannot exceed the grand total (' + total_grand.toFixed(2) + ')');
                e.preventDefault();
                return;
            }

            // Sync hidden fields if they are still used by other parts of the system
            // Note: Multiple payment arrays are already updated via the change event handlers
            $('input[name="order_tax_rate"]').val($('select[name="order_tax_rate_select"]').val());
            $('input[name="order_tax_rate"]').val($('select[name="order_tax_rate_select"]').val());
        });

        $('#product-table').DataTable({
            "order": [],
            'pageLength': product_row_number,
            'language': {
                'emptyTable': ' ',
                'zeroRecords': ' ',
                'paginate': {
                    'previous': '<i class="fa fa-angle-left"></i>',
                    'next': '<i class="fa fa-angle-right"></i>'
                }
            },
            dom: 'tp'
        });
        // Intercept form submit to ensure validation
        $("#submit-btn").off("click").on("click", function (e) {
            calculatePOSSummary(); // Final sync before validation
            
            var total = parseFloat($('#finalize_total_amount').val()) || 0;
            
            var paid_amount = 0;
            $('.paying_amount').each(function() {
                paid_amount += parseFloat($(this).val()) || 0;
            });

            var p_type = $('#finalize_payment_type').val();
            
            if (p_type === 'Full' && paid_amount <= 0) {
                alert("Paying Amount cannot be 0 for Full Payment.");
                return false;
            }

            if (paid_amount > total) {
                alert("Paying Amount cannot exceed Total Billing Amount.");
                return false;
            }
            
            // Append payment_type, due_amount so controller can capture them (if needed)
            if($('input[name="payment_type_manual"]').length == 0) {
                $('.payment-form').append('<input type="hidden" name="payment_type_manual" id="hidden_payment_type">');
                $('.payment-form').append('<input type="hidden" name="due_amount_manual" id="hidden_due_amount">');
            }
            $('#hidden_payment_type').val($('#finalize_payment_type').val());
            $('#hidden_due_amount').val($('#finalize_due_amount_val').val());

            if (!$('.payment-form')[0].checkValidity()) {
                $('.payment-form')[0].reportValidity();
                return false;
            }

            $('.payment-form').submit();
        });

        // Delivery Date based Status logic
        $(document).on('change', 'input[name="delivery_date"]', function() {
            var delivery_date = $(this).val();
            var $saleStatus = $('input[name="sale_status"]');
            
            if (delivery_date) {
                $saleStatus.val(2); // Delivery Pending
            } else {
                $saleStatus.val(1); // Completed
            }
        });

        // Initial check when finalize modal is revealed
        $('#finalize-sale-modal').on('shown.bs.modal', function () {
            $('input[name="delivery_date"]').val('').trigger('change');
            $('#finalize_discount').on('input', function() {
                global_discount_percentage = parseFloat($(this).val()) || 0;
                $('input[name="order_discount"]').val(global_discount_percentage);
                applyGlobalDiscount();
                calculateGrandTotal();
                
                // Update modal with refreshed values
                var grand_total = parseFloat($('#grand-total').text());
                var tax = parseFloat($('input[name="order_tax"]').val()) || 0;
                $('#finalize_billing_amount').val(grand_total.toFixed(2));
                $('#finalize_tax').val(tax.toFixed(2));
                calculatePOSSummary();
            });

            $('#finalize_tax, #finalize_total_amount').on('input', function() {
                calculatePOSSummary();
            });
        });

        $('#finalize_payment_type').on('change', function() {
            var total = parseFloat($('#finalize_total_amount').val()) || 0;
            var $firstCard = $('#payment-section-container .payment-card').first();
            var val = $(this).val();
            
            if (val === 'Full') {
                // Auto-fill entire total into the first payment card
                if ($firstCard.length > 0) {
                    $firstCard.find('.paying_amount').val(total.toFixed(2));
                    $firstCard.find('.received_amount').prop('readonly', false).val(total.toFixed(2)).trigger('input');
                    $firstCard.find('.change-label').text('Change: ');
                }
            } else if (val === 'Advance') {
                // Advance payment selected
                if ($firstCard.length > 0) {
                    $firstCard.find('.paying_amount').val('');
                    // Set received to billing_amount strictly for advance
                    $firstCard.find('.received_amount').prop('readonly', false).val(total.toFixed(2)).trigger('input');
                    $firstCard.find('.change-label').text('Balance Due: ');
                }
            } else {
                // Multiple payment selected
                if ($firstCard.length > 0) {
                    $firstCard.find('.paying_amount').val('');
                    $firstCard.find('.received_amount').prop('readonly', false).val(total.toFixed(2)).trigger('input');
                    $firstCard.find('.change-label').text('Change: ');
                }
            }
        });

    </script>
    <script type="text/javascript" src="https://js.stripe.com/v3/"></script>
    <script src="https://unpkg.com/html5-qrcode"></script>
    <script type="text/javascript">
        var html5QrCode = null;
        var isScanning = false;

        $('#camera-scan-btn').on('click', function () {
            $('#camera-scan-modal').modal('show');
        });

        $('#camera-scan-modal').on('shown.bs.modal', function () {
            if (!html5QrCode) {
                html5QrCode = new Html5Qrcode("reader");
            }
            startScanner($('#camera-selector').val());
        });

        function startScanner(facingMode) {
            if (isScanning) {
                html5QrCode.stop().then((ignore) => {
                    isScanning = false;
                    startScanningInternal(facingMode);
                }).catch(err => {
                    startScanningInternal(facingMode);
                });
            } else {
                startScanningInternal(facingMode);
            }
        }

        function startScanningInternal(facingMode) {
            const config = { fps: 10, qrbox: { width: 250, height: 250 } };
            html5QrCode.start({ facingMode: facingMode }, config, (decodedText, decodedResult) => {
                // On success
                $("#lims_productcodeSearch").val(decodedText);
                $('#camera-scan-modal').modal('hide');
                productSearch(decodedText);
            }).then(() => {
                 isScanning = true;
            }).catch((err) => {
                console.error(err);
                if (facingMode === 'environment') {
                    console.log("Back camera not available. Switching to front...");
                    $('#camera-selector').val('user');
                    startScanner('user');
                } else {
                     alert("Unable to start camera scanner. Please ensure camera permissions are granted.");
                }
                isScanning = false;
            });
        }

        $('#camera-selector').on('change', function() {
            startScanner($(this).val());
        });

        $('#camera-scan-modal').on('hidden.bs.modal', function () {
            if (isScanning && html5QrCode) {
                html5QrCode.stop().then((ignore) => {
                    isScanning = false;
                }).catch((err) => {
                    // Stop failed, handle it.
                });
            }
        });
    </script>
    <script type="text/javascript">
        let calcVal = "0";
        let isNewCalc = true;


        $('.calc-num-pro').on('click', function () {
            let num = $(this).text();
            if (calcVal === "0" || isNewCalc) {
                calcVal = num;
                isNewCalc = false;
            } else {
                calcVal += num;
            }
            updateCalcDisplay();
        });

        $('.calc-op-pro').on('click', function () {
            let op = $(this).text();
            if (op === '%') {
                try {
                    calcVal = (eval(calcVal) / 100).toString();
                } catch (e) {
                    calcVal = "Error";
                }
            } else {
                calcVal += " " + op + " ";
            }
            isNewCalc = false;
            updateCalcDisplay();
        });

        $('#calc-backspace').on('click', function () {
            if (calcVal.length > 1) {
                calcVal = calcVal.trim();
                calcVal = calcVal.substring(0, calcVal.length - 1);
                calcVal = calcVal.trim();
                if (calcVal === "") calcVal = "0";
            } else {
                calcVal = "0";
            }
            updateCalcDisplay();
        });

        $('#calc-clear').on('click', function () {
            calcVal = "0";
            isNewCalc = true;
            updateCalcDisplay();
        });

        $('#calc-equal').on('click', function () {
            try {
                let result = eval(calcVal);
                calcVal = result.toString();
                isNewCalc = true;
            } catch (e) {
                calcVal = "Error";
            }
            updateCalcDisplay();
        });

        function updateCalcDisplay() {
            $('#calc-display').val(calcVal);
        }

        $('#document-input').on('change', function() {
            var previews = $('#document-previews');
            previews.empty();
            var files = this.files;

            if (files) {
                Array.from(files).forEach(function(file) {
                    var reader = new FileReader();
                    var fileType = file.type;
                    var fileName = file.name;

                    reader.onload = function(e) {
                        var html = '<div class="document-preview-item" style="position: relative; width: 80px; height: 80px; border: 1px solid #ddd; padding: 2px; border-radius: 4px; overflow: hidden; background: #fff;">';
                        if (fileType.match('image.*')) {
                            html += '<img src="' + e.target.result + '" style="width: 100%; height: 100%; object-fit: cover;" title="' + fileName + '">';
                        } else {
                            html += '<div style="display: flex; align-items: center; justify-content: center; height: 100%; flex-direction: column; font-size: 10px; text-align: center;">';
                            html += '<i class="fa fa-file" style="font-size: 24px; color: #666;"></i>';
                            html += '<span style="display: block; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; width: 100%; padding: 0 4px;">' + fileName + '</span>';
                            html += '</div>';
                        }
                        html += '</div>';
                        previews.append(html);
                    }
                    reader.readAsDataURL(file);
                });
            }
        });
    </script>

@endpush