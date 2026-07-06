 @extends('layout.main')
<style>
    .card {
        border-radius: 16px;
        border: none;
        box-shadow: 0 1px 3px rgba(0,0,0,0.12), 0 1px 2px rgba(0,0,0,0.24);
    }
    .card-header {
        background: transparent;
        border-bottom: 1px solid #f1f5f9;
        padding: 1.5rem;
    }
    .card-header h4 {
        margin: 0;
        font-weight: 700;
        color: #1e293b;
    }
    .card-body {
        padding: 2rem;
    }

    /* Status Badges */
    .badge-status {
        padding: 0.5rem 1rem;
        border-radius: 9999px;
        font-weight: 600;
        font-size: 0.75rem;
        text-transform: uppercase;
        letter-spacing: 0.025em;
        display: inline-flex;
        align-items: center;
    }
    .badge-completed { background-color: #ecfdf5; color: #059669; }
    .badge-pending { background-color: #fffbeb; color: #d97706; }
    .badge-sent { background-color: #eff6ff; color: #2563eb; }
    .badge-ordered { background-color: #f5f3ff; color: #7c3aed; }
    
    .badge-paid { background-color: #ecfdf5; color: #059669; }
    .badge-due { background-color: #fef2f2; color: #dc2626; }
    .badge-partial { background-color: #fff7ed; color: #ea580c; }

    /* Table Styling */
    .premium-table {
        border-collapse: separate;
        border-spacing: 0;
    }
    .premium-table thead th {
        background-color: #f8fafc !important;
        color: #64748b !important;
        font-weight: 600 !important;
        text-transform: uppercase !important;
        font-size: 0.75rem !important;
        letter-spacing: 0.05em !important;
        padding: 1rem !important;
        border: none !important;
    }
    .premium-table tbody td {
        padding: 1rem !important;
        vertical-align: middle !important;
        border-bottom: 1px solid #f1f5f9 !important;
        color: #1e293b !important;
        font-size: 0.9rem !important;
    }
    .premium-table tbody tr:hover {
        background-color: #f1f5f9 !important;
    }

    .reference-text {
        font-weight: 700;
        color: #4f46e5;
        font-family: 'Monaco', 'Consolas', monospace;
    }

    .grand-total-text {
        font-weight: 800;
        color: #1e293b;
    }

    .btn-primary {
        background: #4f46e5 !important;
        border: none !important;
        padding: 0.6rem 1.5rem !important;
        font-weight: 600 !important;
        border-radius: 10px !important;
        transition: all 0.2s !important;
    }
    .btn-primary:hover {
        background: #4338ca !important;
        transform: translateY(-1px) !important;
        box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06) !important;
    }
</style>
<?php $__env->startSection('content'); ?>

@include('sale.modal_details')
    <?php if(session()->has('message')): ?>
        <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button><?php echo session()->get('message'); ?>

            <?php if(session('whatsapp_number') && session('whatsapp_message')): ?>
                <br><br><a href="https://wa.me/<?php echo e(session('whatsapp_number')); ?>?text=<?php echo e(urlencode(session('whatsapp_message'))); ?>" target="_blank" class="btn btn-success" style="display: inline-block; width: auto;"><i class="fa fa-whatsapp"></i> Send Bill to WhatsApp</a>
            <?php endif; ?>
        </div>
    <?php endif; ?>
    <?php if(session()->has('not_permitted')): ?>
        <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button><?php echo e(session()->get('not_permitted')); ?>

        </div>
    <?php endif; ?>

     <section class="forms">
    <div class="container-fluid">
        <!-- Header & Actions -->
        <div class="d-flex flex-wrap justify-content-between align-items-center mb-4">
            <div>
                <h1 class="h3 font-weight-bold text-dark mb-1">Sale List</h1>
                <p class="text-muted small mb-0">Manage and track your sales across all warehouses.</p>
            </div>
            <div class="action-buttons">
                <?php if(in_array('sales-add', $all_permission)): ?>
                    <a href="<?php echo e(route('sales.create')); ?>" class="btn btn-primary shadow-sm mr-2"><i class="dripicons-plus mr-1"></i> Add Sale</a>
                    <a href="<?php echo e(url('sales/sale_by_csv')); ?>" class="btn btn-outline-primary border-2 font-weight-bold shadow-sm px-4" style="border-radius: 10px;"><i class="dripicons-copy mr-1"></i> Import Sale</a>
                <?php endif; ?>
            </div>
        </div>

        <!-- Modern Filter Card -->
        <div class="card mb-4">
            <div class="card-body py-3">
                <?php echo Form::open(['route' => 'sales.index', 'method' => 'get']); ?>
                <div class="row align-items-end">
                    <div class="col-md-5">
                        <div class="form-group mb-0">
                            <label class="small font-weight-bold text-uppercase text-muted mb-2 d-block">Date Range</label>
                            <div class="input-group">
                                <div class="input-group-prepend">
                                    <span class="input-group-text bg-white border-right-0" style="border-radius: 8px 0 0 8px;"><i class="dripicons-calendar"></i></span>
                                </div>
                                <input type="text" class="daterangepicker-field form-control border-left-0" style="border-radius: 0 8px 8px 0;"
                                    value="<?php echo e($starting_date); ?> To <?php echo e($ending_date); ?>" required />
                                <input type="hidden" name="starting_date" value="<?php echo e($starting_date); ?>" />
                                <input type="hidden" name="ending_date" value="<?php echo e($ending_date); ?>" />
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4 <?php if(\Auth::user()->role_id > 2): ?> <?php echo e('d-none'); ?> <?php endif; ?>">
                        <div class="form-group mb-0">
                            <label class="small font-weight-bold text-uppercase text-muted mb-2 d-block">Warehouse</label>
                            <select id="warehouse_id" name="warehouse_id" class="selectpicker form-control"
                                data-live-search="true" data-live-search-style="begins" title="All Warehouses">
                                <option value="0">All Warehouses</option>
                                <?php $__currentLoopData = $lims_warehouse_list; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $warehouse): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                                    <?php if($warehouse->id == $warehouse_id): ?>
                                        <option selected value="<?php echo e($warehouse->id); ?>"><?php echo e($warehouse->name); ?></option>
                                    <?php else: ?>
                                        <option value="<?php echo e($warehouse->id); ?>"><?php echo e($warehouse->name); ?></option>
                                    <?php endif; ?>
                                <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                            </select>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <button class="btn btn-primary btn-block shadow-sm" id="filter-btn" type="submit">
                            <i class="fa fa-filter mr-1"></i> Apply Filter
                        </button>
                    </div>
                </div>
                <?php echo Form::close(); ?>
            </div>
        </div>

        <!-- Table Container -->
        <div class="card overflow-hidden">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table id="sale-table" class="table premium-table sale-list table-hover" style="width: 100%">
                        <thead>
                            <tr>
                                <th class="not-exported"></th>
                                <th>Date</th>
                                <th>Reference</th>
                                <th>Biller</th>
                                <th>Customer</th>
                                <th>Delivery Date</th>
                                <th>Sale Status</th>
                                <th>Payment Status</th>
                                <th>Grand Total</th>
                                <th>Depreciate</th>
                                <th>Paid</th>
                                <th>Due</th>
                                <th>Attachment</th>
                                <th class="not-exported">Action</th>
                            </tr>
                        </thead>

                        <tfoot class="tfoot active">
                            <th></th>
                            <th>Total</th>
                            <th></th>
                            <th></th>
                            <th></th>
                            <th></th>
                            <th></th>
                            <th></th>
                            <th></th>
                            <th></th>
                            <th></th>
                            <th></th>
                            <th></th>
                            <th></th>
                        </tfoot>
                    </table>
                </div>
            </div>
        </div>
    </div>
</section>


    <div id="view-payment" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
        class="modal fade text-left">
        <div role="document" class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 id="exampleModalLabel" class="modal-title">All Payment
                    </h5>
                    <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span aria-hidden="true"><i
                                class="dripicons-cross"></i></span></button>
                </div>
                <div class="modal-body">
                    <table class="table table-hover payment-list">
                        <thead>
                            <tr>
                                <th>date</th>
                                <th>reference</th>
                                <th>Account</th>
                                <th>Amount</th>
                                <th>Payment Mode</th>
                                <th>action</th>
                            </tr>
                        </thead>
                        <tbody>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <div id="add-payment" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
        class="modal fade text-left">
        <div role="document" class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 id="exampleModalLabel" class="modal-title">Add Payment</h5>
                    <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span aria-hidden="true"><i
                                class="dripicons-cross"></i></span></button>
                </div>
                <div class="modal-body">
                    <?php echo Form::open(['route' => 'sale.add-payment', 'method' => 'post', 'files' => true, 'class' => 'payment-form']); ?>

                    <input type="hidden" name="balance" id="modal_balance">
                    <div class="row mb-3 pb-3 border-bottom" style="background:#f8f9fa; padding: 15px; border-radius: 5px;">
                        <div class="col-md-12 mb-2"><strong>Payment Details</strong></div>
                        <div class="col-md-4">
                            <label>Payment Date</label>
                            <input type="text" name="created_at" class="form-control date" value="{{date('d-m-Y')}}" required>
                        </div>
                        <div class="col-md-8 mt-1 d-flex align-items-center justify-content-between">
                            <h5 class="mt-2 mb-0">Newly Added: <span id="payment_done_text" class="text-success">0.00</span></h5>
                            <h5 class="mt-2 mb-0">Remaining Due: <span id="finalize_due_amount_text" class="text-success">0.00</span></h5>
                            <input type="hidden" name="due_amount" id="finalize_due_amount_val" value="0">
                        </div>
                    </div>

                    <div id="payment-section-container">
                        <!-- Payment sections will be added here -->
                    </div>

                    <div class="row mt-3" id="add-more-payment-container" style="display:none;">
                        <div class="col-md-12">
                            <button type="button" id="add-more-payment-btn" class="btn btn-info btn-block"><i class="fa fa-plus"></i> Add Another Payment Row</button>
                        </div>
                    </div>

                    <input type="hidden" name="sale_id">

                    <button type="submit" class="btn btn-primary">submit</button>
                    <?php echo e(Form::close()); ?>

                </div>
            </div>
        </div>
    </div>

    <div id="edit-payment" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
        class="modal fade text-left">
        <div role="document" class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 id="exampleModalLabel" class="modal-title">Update Payment</h5>
                    <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span aria-hidden="true"><i
                                class="dripicons-cross"></i></span></button>
                </div>
                <div class="modal-body">
                    <?php echo Form::open(['route' => 'sale.update-payment', 'method' => 'post', 'class' => 'payment-form']); ?>

                    <div class="row">
                        <div class="col-md-6">
                            <label>Recieved Amount *</label>
                            <input type="text" name="edit_paying_amount" class="form-control numkey" step="any" required>
                        </div>
                        <div class="col-md-6">
                            <label>Paying Amount *</label>
                            <input type="text" name="edit_amount" class="form-control" step="any" required>
                        </div>
                        <div class="col-md-6 mt-1">
                            <label>Change : </label>
                            <p class="change ml-2">0.00</p>
                        </div>
                        <div class="col-md-6 mt-1">
                            <label>Payment Mode</label>
                            <select name="edit_paid_by_id" class="form-control selectpicker">
                                <option value="1">Cash</option>
                                <option value="8">UPI</option>
                                <option value="2">Gift Card</option>
                                <option value="3">Credit Card</option>
                                <option value="4">Cheque</option>
                                <option value="5">Paypal</option>
                                <option value="6">Deposit</option>
                                <?php if($lims_reward_point_setting_data->is_active): ?>
                                    <option value="7">Points</option>
                                <?php endif; ?>
                            </select>
                        </div>
                        <div class="col-md-6 mt-1">
                            <label>Date</label>
                            <input type="text" name="created_at" class="form-control date" value="">
                        </div>
                    </div>
                    <div class="gift-card form-group">
                        <label> Gift Card *</label>
                        <select id="gift_card_id" name="gift_card_id" class="selectpicker form-control"
                            data-live-search="true" data-live-search-style="begins" title="Select Gift Card...">
                            <?php $__currentLoopData = $lims_gift_card_list; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $gift_card): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                                <option value="<?php echo e($gift_card->id); ?>"><?php echo e($gift_card->card_no); ?></option>
                            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                        </select>
                    </div>
                    <div class="form-group mt-2">
                        <div class="card-element" class="form-control">
                        </div>
                        <div class="card-errors" role="alert"></div>
                    </div>
                    <div id="edit-cheque">
                        <div class="form-group">
                            <label>Cheque Number *</label>
                            <input type="text" name="edit_cheque_no" class="form-control">
                        </div>
                    </div>
                    <div class="form-group">
                        <label> Account</label>
                        <select class="form-control selectpicker" name="account_id">
                            <?php $__currentLoopData = $lims_account_list; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $account): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                                <option value="<?php echo e($account->id); ?>"><?php echo e($account->name); ?> [<?php echo e($account->account_no); ?>]
                                </option>
                            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Payment Note</label>
                        <textarea rows="3" class="form-control" name="edit_payment_note"></textarea>
                    </div>

                    <input type="hidden" name="payment_id">

                    <button type="submit" class="btn btn-primary">update</button>
                    <?php echo e(Form::close()); ?>

                </div>
            </div>
        </div>
    </div>

    <div id="add-delivery" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
        class="modal fade text-left">
        <div role="document" class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 id="exampleModalLabel" class="modal-title">Add Delivery</h5>
                    <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span aria-hidden="true"><i
                                class="dripicons-cross"></i></span></button>
                </div>
                <div class="modal-body">
                    <?php echo Form::open(['route' => 'delivery.store', 'method' => 'post', 'files' => true]); ?>

                    <div class="row">
                        <div class="col-md-6 form-group">
                            <label>Delivery Reference</label>
                            <p id="dr"></p>
                        </div>
                        <div class="col-md-6 form-group">
                            <label>Sale Reference</label>
                            <p id="sr"></p>
                        </div>
                        <div class="col-md-12 form-group">
                            <label>Status *</label>
                            <select name="status" required class="form-control selectpicker">
                                <option value="1">Packing</option>
                                <option value="2">Delivering</option>
                                <option value="3">Delivered</option>
                            </select>
                        </div>
                        <div class="col-md-6 mt-2 form-group">
                            <label>Delivered By</label>
                            <input type="text" name="delivered_by" class="form-control">
                        </div>
                        <div class="col-md-6 mt-2 form-group">
                            <label>Recieved By </label>
                            <input type="text" name="recieved_by" class="form-control">
                        </div>
                        <div class="col-md-6 form-group">
                            <label>customer *</label>
                            <p id="customer"></p>
                        </div>
                        <div class="col-md-6 form-group">
                            <label>Attach File</label>
                            <input type="file" name="file" class="form-control">
                        </div>
                        <div class="col-md-6 form-group">
                            <label>Address *</label>
                            <textarea rows="3" name="address" class="form-control" required></textarea>
                        </div>
                        <div class="col-md-6 form-group">
                            <label>Note</label>
                            <textarea rows="3" name="note" class="form-control"></textarea>
                        </div>
                    </div>
                    <input type="hidden" name="reference_no">
                    <input type="hidden" name="sale_id">
                    <button type="submit" class="btn btn-primary">submit</button>
                    <?php echo e(Form::close()); ?>

                </div>
            </div>
        </div>
    </div>
<?php $__env->stopSection(); ?>

<?php $__env->startPush('scripts'); ?>
    <script type="text/javascript">
        $("ul#sale").siblings('a').attr('aria-expanded', 'true');
        $("ul#sale").addClass("show");
        $("ul#sale #sale-list-menu").addClass("active");
        var public_key = <?php echo json_encode($lims_pos_setting_data->stripe_public_key); ?>;
        var all_permission = <?php echo json_encode($all_permission); ?>;
        var reward_point_setting = <?php echo json_encode($lims_reward_point_setting_data); ?>;
        var sale_id = [];
        var user_verified = <?php echo json_encode(env('USER_VERIFIED')); ?>;

        $.ajaxSetup({
            headers: {
                'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
            }
        });

        $(".daterangepicker-field").daterangepicker({
            callback: function (startDate, endDate, period) {
                var starting_date = startDate.format('YYYY-MM-DD');
                var ending_date = endDate.format('YYYY-MM-DD');
                var title = starting_date + ' To ' + ending_date;
                $(this).val(title);
                $('input[name="starting_date"]').val(starting_date);
                $('input[name="ending_date"]').val(ending_date);
            }
        });

        $('.date').datepicker({
            format: "dd-mm-yyyy",
            autoclose: true,
            todayHighlight: true
        });

        $('.selectpicker').selectpicker('refresh');

        <?php
            $balance = [];
            $expired_date = [];
            if(isset($lims_gift_card_list)){
                foreach ($lims_gift_card_list as $gift_card) {
                    $balance[$gift_card->id] = $gift_card->amount - $gift_card->expense;
                    $expired_date[$gift_card->id] = $gift_card->expired_date;
                }
            }
        ?>

        var balance = <?php echo json_encode($balance); ?>;
        var expired_date = <?php echo json_encode($expired_date); ?>;
        var current_date = <?php echo json_encode(date('Y-m-d')); ?>;
        var payment_date = [];
        var payment_reference = [];
        var paid_amount = [];
        var paying_method = [];
        var payment_id = [];
        var payment_note = [];
        var account = [];
        var deposit;

        $(".gift-card").hide();
        $(".card-element").hide();
        $("#cheque").hide();
        $('#view-payment').modal('hide');

        $(document).on("click", "tr.sale-link td:not(:first-child, :last-child)", function () {
            var sale = $(this).parent().data('sale');
            saleDetails(sale);
        });

        $(document).on("click", ".view", function () {
            var sale = $(this).parent().parent().parent().parent().parent().data('sale');
            saleDetails(sale);
        });

        $("#print-btn").on("click", function () {
            var id = $(this).closest('.modal-content').find('input[name="sale_id"]').val();
            window.open('sales/gen_invoice/' + id, '_blank');
        });

        $(document).on("click", "table.sale-list tbody .add-payment", function (e) {
            rowindex = $(this).closest('tr').index();
            deposit = $('table.sale-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.deposit').val();
            var sale_id = $(this).data('id').toString();
            
            $.get('sales/get_sale_balance/' + sale_id, function(data) {
                if(data.remaining_due <= 0) {
                    $('#add-payment').modal('hide');
                    alert('Already Paid');
                    return;
                }
                $('#add-payment input[name="balance"]').val(data.remaining_due);
                $('#add-payment input[name="sale_id"]').val(sale_id);

                $('#payment-section-container').empty();
                payment_row_id = 0;
                renderPaymentSection(payment_row_id);
                calculatePOSSummary();
            });
        });

        var current_sale_id;
        $(document).on("click", "table.sale-list tbody .get-payment", function (event) {
            rowindex = $(this).closest('tr').index();
            deposit = $('table.sale-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.deposit').val();
            var id = $(this).data('id').toString();
            current_sale_id = id;
            $.get('sales/getpayment/' + id, function (data) {
                $(".payment-list tbody").remove();
                var newBody = $("<tbody>");
                payment_date = data[0];
                payment_reference = data[1];
                paid_amount = data[2];
                paying_method = data[3];
                payment_id = data[4];
                payment_note = data[5];
                cheque_no = data[6];
                gift_card_id = data[7];
                change = data[8];
                paying_amount = data[9];
                account_name = data[10];
                account_id = data[11];

                $.each(payment_date, function (index) {
                    var newRow = $("<tr>");
                    var cols = '';

                    cols += '<td>' + payment_date[index] + '</td>';
                    cols += '<td>' + payment_reference[index] + '</td>';
                    cols += '<td>' + account_name[index] + '</td>';
                    cols += '<td>' + paid_amount[index] + '</td>';
                    cols += '<td>' + paying_method[index] + '</td>';
                    if (paying_method[index] != 'Paypal')
                        cols +=
                            '<td><div class="btn-group"><button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">action<span class="caret"></span><span class="sr-only">Toggle Dropdown</span></button><ul class="dropdown-menu edit-options dropdown-menu-right dropdown-default" user="menu"><li><button type="button" class="btn btn-link edit-btn" data-id="' +
                            payment_id[index] +
                            '" data-clicked=false data-toggle="modal" data-target="#edit-payment"><i class="dripicons-document-edit"></i> edit</button></li><li class="divider"></li><?php echo e(Form::open(['route' => 'sale.delete-payment', 'method' => 'post'])); ?><li><input type="hidden" name="id" value="' +
                            payment_id[index] +
                            '" /> <button type="submit" class="btn btn-link" onclick="return confirmPaymentDelete()"><i class="dripicons-trash"></i> delete</button></li><?php echo e(Form::close()); ?></ul></div></td>';
                    else
                        cols +=
                            '<td><div class="btn-group"><button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">action<span class="caret"></span><span class="sr-only">Toggle Dropdown</span></button><ul class="dropdown-menu edit-options dropdown-menu-right dropdown-default" user="menu"><?php echo e(Form::open(['route' => 'sale.delete-payment', 'method' => 'post'])); ?><li><input type="hidden" name="id" value="' +
                            payment_id[index] +
                            '" /> <button type="submit" class="btn btn-link" onclick="return confirmPaymentDelete()"><i class="dripicons-trash"></i> delete</button></li><?php echo e(Form::close()); ?></ul></div></td>';

                    newRow.append(cols);
                    newBody.append(newRow);
                    $("table.payment-list").append(newBody);
                });
                $('#view-payment').modal('show');
            });
        });

        $("table.payment-list").on("click", ".edit-btn", function (event) {
            $(".edit-btn").attr('data-clicked', true);
            $(".card-element").hide();
            $("#edit-cheque").hide();
            $('.gift-card').hide();
            $('#edit-payment select[name="edit_paid_by_id"]').prop('disabled', false);
            var id = $(this).data('id').toString();
            $.each(payment_id, function (index) {
                if (payment_id[index] == parseFloat(id)) {
                    $('input[name="payment_id"]').val(payment_id[index]);
                    
                    var method_id = 1; // Default Cash
                    if (paying_method[index] == 'Cash')
                        method_id = 1;
                    else if (paying_method[index] == 'Gift Card') {
                        method_id = 2;
                        $('#edit-payment select[name="gift_card_id"]').val(gift_card_id[index]);
                        $('.gift-card').show();
                        $('#edit-payment select[name="edit_paid_by_id"]').prop('disabled', true);
                    } else if (paying_method[index] == 'Credit Card') {
                        method_id = 3;
                        $.getScript("public/vendor/stripe/checkout.js");
                        $(".card-element").show();
                        $('#edit-payment select[name="edit_paid_by_id"]').prop('disabled', true);
                    } else if (paying_method[index] == 'Cheque') {
                        method_id = 4;
                        $("#edit-cheque").show();
                        $('input[name="edit_cheque_no"]').val(cheque_no[index]);
                        $('input[name="edit_cheque_no"]').attr('required', true);
                    } else if (paying_method[index] == 'Deposit')
                        method_id = 6;
                    else if (paying_method[index] == 'Points') {
                        method_id = 7;
                    } else if (paying_method[index] == 'Upi' || paying_method[index] == 'UPI') {
                        method_id = 8;
                    }

                    $('select[name="edit_paid_by_id"]').val(method_id);
                    
                    // Auto-set account based on method if needed
                    var acc_id = account_id[index];
                    if(method_id == 8) acc_id = 4; // Force HDFC for UPI
                    else if(method_id == 1 && !acc_id) acc_id = '<?php echo e(optional($lims_account_list->where('is_default', true)->first())->id ?? 0); ?>';

                    $('#edit-payment select[name="account_id"]').val(acc_id);
                    $('.selectpicker').selectpicker('refresh');
                    
                    $("#payment_reference").html(payment_reference[index]);
                    $('input[name="edit_paying_amount"]').val(paying_amount[index]);
                    $('#edit-payment .change').text(change[index]);
                    $('input[name="edit_amount"]').val(paid_amount[index]);
                    $('input[name="created_at"]').val(payment_date[index]);
                    $('textarea[name="edit_payment_note"]').val(payment_note[index]);
                    return false;
                }
            });
            // $('#view-payment').modal('hide'); // Comment out if we want to keep it open
        });

        $('select[name="paid_by_id"]').on("change", function () {
            var id = $(this).val();
            $('input[name="cheque_no"]').attr('required', false);
            $('#add-payment select[name="gift_card_id"]').attr('required', false);
            $(".payment-form").off("submit");
            if (id == 2) {
                $(".gift-card").show();
                $(".card-element").hide();
                $("#cheque").hide();
                $('#add-payment select[name="gift_card_id"]').attr('required', true);
            } else if (id == 3) {
                $.getScript("public/vendor/stripe/checkout.js");
                $(".card-element").show();
                $(".gift-card").hide();
                $("#cheque").hide();
            } else if (id == 4) {
                $("#cheque").show();
                $(".gift-card").hide();
                $(".card-element").hide();
                $('input[name="cheque_no"]').attr('required', true);
            } else if (id == 5) {
                $(".card-element").hide();
                $(".gift-card").hide();
                $("#cheque").hide();
            } else {
                $(".card-element").hide();
                $(".gift-card").hide();
                $("#cheque").hide();
                if (id == 6) {
                    if ($('#add-payment input[name="amount"]').val() > parseFloat(deposit))
                        alert('Amount exceeds customer deposit! Customer deposit : ' + deposit);
                } else if (id == 7) {
                    pointCalculation($('#add-payment input[name="amount"]').val());
                }
            }

            var id = $(this).val();
            var $accountDropdown = $('#add-payment select[name="account_id"]');
            if (id == '8') { // UPI
                $accountDropdown.val('4');
            } else if (id == '1') { // Cash
                $accountDropdown.val('<?php echo e(optional($lims_account_list->where('is_default', true)->first())->id ?? 0); ?>');
            }
            $accountDropdown.selectpicker('refresh');
        });

        $('#add-payment select[name="gift_card_id"]').on("change", function () {
            var id = $(this).val();
            if (expired_date[id] < current_date)
                alert('This card is expired!');
            else if ($('#add-payment input[name="amount"]').val() > balance[id]) {
                alert('Amount exceeds card balance! Gift Card balance: ' + balance[id]);
            }
        });

        // Legacy single-payment amount handlers removed: multiple payments use 'calculatePOSSummary' dynamically.

        $('select[name="edit_paid_by_id"]').on("change", function () {
            var id = $(this).val();
            $('input[name="edit_cheque_no"]').attr('required', false);
            $('#edit-payment select[name="gift_card_id"]').attr('required', false);
            $(".payment-form").off("submit");
            if (id == 2) {
                $(".card-element").hide();
                $("#edit-cheque").hide();
                $('.gift-card').show();
                $('#edit-payment select[name="gift_card_id"]').attr('required', true);
            } else if (id == 3) {
                $(".edit-btn").attr('data-clicked', true);
                $.getScript("public/vendor/stripe/checkout.js");
                $(".card-element").show();
                $("#edit-cheque").hide();
                $('.gift-card').hide();
            } else if (id == 4) {
                $("#edit-cheque").show();
                $(".card-element").hide();
                $('.gift-card').hide();
                $('input[name="edit_cheque_no"]').attr('required', true);
            } else {
                $(".card-element").hide();
                $("#edit-cheque").hide();
                $('.gift-card').hide();
                if (id == 6) {
                    if ($('input[name="edit_amount"]').val() > parseFloat(deposit))
                         alert('Amount exceeds customer deposit! Customer deposit : ' + deposit);
                } else if (id == 7) {
                    pointCalculation($('input[name="edit_amount"]').val());
                }
            }

            var $accountDropdown = $('#edit-payment select[name="account_id"]');
            if (id == '8') { // UPI
                $accountDropdown.val('4');
            } else if (id == '1') { // Cash
                $accountDropdown.val('<?php echo e(optional($lims_account_list->where('is_default', true)->first())->id ?? 0); ?>');
            }
            $accountDropdown.selectpicker('refresh');
        });

        $('#edit-payment select[name="gift_card_id"]').on("change", function () {
            var id = $(this).val();
            if (expired_date[id] < current_date)
                alert('This card is expired!');
            else if ($('#edit-payment input[name="edit_amount"]').val() > balance[id])
                alert('Amount exceeds card balance! Gift Card balance: ' + balance[id]);
        });

        $('input[name="edit_paying_amount"]').on("input", function () {
            $(".change").text(parseFloat($(this).val() - $('input[name="edit_amount"]').val()).toFixed(2));
        });

        $('input[name="edit_amount"]').on("input", function () {
            if ($(this).val() > parseFloat($('input[name="edit_paying_amount"]').val())) {
                alert('Paying amount cannot be bigger than recieved amount');
                $(this).val('');
            }
            $(".change").text(parseFloat($('input[name="edit_paying_amount"]').val() - $(this).val()).toFixed(2));
            var amount = $(this).val();
            var id = $('#edit-payment select[name="gift_card_id"]').val();
            if (amount > balance[id]) {
                alert('Amount exceeds card balance! Gift Card balance: ' + balance[id]);
            }
            var id = $('#edit-payment select[name="edit_paid_by_id"]').val();
            if (id == 6) {
                if (amount > parseFloat(deposit))
                    alert('Amount exceeds customer deposit! Customer deposit : ' + deposit);
            } else if (id == 7) {
                pointCalculation(amount);
            }
        });

        $(document).on("click", "table.sale-list tbody .add-delivery", function (event) {
            var id = $(this).data('id').toString();
            $.get('delivery/create/' + id, function (data) {
                $('#dr').text(data[0]);
                $('#sr').text(data[1]);

                $('select[name="status"]').val(data[2]);
                $('.selectpicker').selectpicker('refresh');
                $('input[name="delivered_by"]').val(data[3]);
                $('input[name="recieved_by"]').val(data[4]);
                $('#customer').text(data[5]);
                $('textarea[name="address"]').val(data[6]);
                $('textarea[name="note"]').val(data[7]);
                $('input[name="reference_no"]').val(data[0]);
                $('input[name="sale_id"]').val(id);
                $('#add-delivery').modal('show');
            });
        });

        function pointCalculation(amount) {
            availablePoints = $('table.sale-list tbody tr:nth-child(' + (rowindex + 1) + ')').find('.points').val();
            required_point = Math.ceil(amount / reward_point_setting['per_point_amount']);
            if (required_point > availablePoints) {
                alert('Customer does not have sufficient points. Available points: ' + availablePoints +
                    '. Required points: ' + required_point);
            }
        }

        var starting_date = $("input[name=starting_date]").val();
        var ending_date = $("input[name=ending_date]").val();
        var warehouse_id = $("#warehouse_id").val();

        $('#sale-table').DataTable({
            "processing": true,
            "serverSide": true,
            "ajax": {
                url: "sales/sale-data",
                data: {
                    all_permission: all_permission,
                    starting_date: starting_date,
                    ending_date: ending_date,
                    warehouse_id: warehouse_id
                },
                dataType: "json",
                type: "post"
            },
            /*rowId: function(data) {
                  return 'row_'+data['id'];
            },*/
            "createdRow": function (row, data, dataIndex) {
                //alert(data);
                $(row).addClass('sale-link');
                $(row).data('sale', data['sale']);
            },
            "columns": [{
                "data": "key"
            },
            {
                "data": "date"
            },
            {
                "data": "reference_no"
            },
            {
                "data": "biller"
            },
            {
                "data": "customer"
            },
            {
                "data": "delivery_date"
            },
            {
                "data": "sale_status"
            },
            {
                "data": "payment_status"
            },
            {
                "data": "grand_total"
            },
            {
                "data": "depreciate"
            },
            {
                "data": "paid_amount"
            },
            {
                "data": "due"
            },
            {
                "data": "attachment"
            },
            {
                "data": "options"
            },
            ],
            'language': {

                'lengthMenu': '_MENU_ records per page',
                "info": '<small>Showing _START_ - _END_ (_TOTAL_)</small>',
                "search": 'Search',
                'paginate': {
                    'previous': '<i class="dripicons-chevron-left"></i>',
                    'next': '<i class="dripicons-chevron-right"></i>'
                }
            },
            order: [
                ['1', 'desc']
            ],
            'columnDefs': [{
                "orderable": false,
                'targets': [0, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13]
            },
            {
                'render': function (data, type, row, meta) {
                    if (type === 'display') {
                        data =
                            '<div class="checkbox"><input type="checkbox" class="dt-checkboxes"><label></label></div>';
                    }

                    return data;
                },
                'checkboxes': {
                    'selectRow': true,
                    'selectAllRender': '<div class="checkbox"><input type="checkbox" class="dt-checkboxes"><label></label></div>'
                },
                'targets': [0]
            },
            {
                'render': function (data, type, row, meta) {
                    if (type === 'display') {
                        return '<span class="reference-text">' + data + '</span>';
                    }
                    return data;
                },
                'targets': [2]
            },
            {
                'render': function (data, type, row, meta) {
                    if (type === 'display') {
                        if (data == 'Completed')
                            return '<span class="badge-status badge-completed">' + data + '</span>';
                        else if (data == 'Pending')
                            return '<span class="badge-status badge-pending">' + data + '</span>';
                        else if (data == 'Sent')
                            return '<span class="badge-status badge-sent">' + data + '</span>';
                        else if (data == 'Ordered')
                            return '<span class="badge-status badge-ordered">' + data + '</span>';
                    }
                    return data;
                },
                'targets': [6]
            },
            {
                'render': function (data, type, row, meta) {
                    if (type === 'display') {
                        if (data == 'Paid')
                            return '<span class="badge-status badge-paid">' + data + '</span>';
                        else if (data == 'Due')
                            return '<span class="badge-status badge-due">' + data + '</span>';
                        else if (data == 'Partial')
                            return '<span class="badge-status badge-partial">' + data + '</span>';
                    }
                    return data;
                },
                'targets': [7]
            },
            {
                'render': function (data, type, row, meta) {
                    if (type === 'display') {
                        return '<span class="grand-total-text">₹ ' + data + '</span>';
                    }
                    return data;
                },
                'targets': [8]
            },
            {
                'render': function (data, type, row, meta) {
                    if (type === 'display') {
                        var pct = parseFloat(data);
                        var color = pct > 20 ? '#059669' : pct > 0 ? '#d97706' : '#94a3b8';
                        return '<span style="background:' + (pct > 20 ? '#ecfdf5' : pct > 0 ? '#fffbeb' : '#f1f5f9') + ';color:' + color + ';padding:0.3rem 0.7rem;border-radius:9999px;font-weight:700;font-size:0.78rem;white-space:nowrap;">' + data + '%</span>';
                    }
                    return data;
                },
                'targets': [9]
            }
            ],
            'select': {
                style: 'multi',
                selector: 'td:first-child'
            },
            'lengthMenu': [
                [10, 25, 50, -1],
                [10, 25, 50, "All"]
            ],
            dom: '<"row"lfB>rtip',
            rowId: 'ObjectID',
            buttons: [{
                extend: 'pdf',
                text: '<i title="export to pdf" class="fa fa-file-pdf-o"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible'
                },
                action: function (e, dt, button, config) {
                    datatable_sum(dt, true);
                    $.fn.dataTable.ext.buttons.pdfHtml5.action.call(this, e, dt, button, config);
                    datatable_sum(dt, false);
                },
                footer: true
            },
            {
                extend: 'csv',
                text: '<i title="export to csv" class="fa fa-file-text-o"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible'
                },
                action: function (e, dt, button, config) {
                    datatable_sum(dt, true);
                    $.fn.dataTable.ext.buttons.csvHtml5.action.call(this, e, dt, button, config);
                    datatable_sum(dt, false);
                },
                footer: true
            },
            {
                extend: 'print',
                text: '<i title="print" class="fa fa-print"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible'
                },
                action: function (e, dt, button, config) {
                    datatable_sum(dt, true);
                    $.fn.dataTable.ext.buttons.print.action.call(this, e, dt, button, config);
                    datatable_sum(dt, false);
                },
                footer: true
            },
            {
                text: '<i title="delete" class="dripicons-cross"></i>',
                className: 'buttons-delete',
                action: function (e, dt, node, config) {
                    if (user_verified == '1') {
                        sale_id.length = 0;
                        $(':checkbox:checked').each(function (i) {
                            if (i) {
                                var sale = $(this).closest('tr').data('sale');
                                sale_id[i - 1] = sale[13];
                            }
                        });
                        if (sale_id.length && confirm("Are you sure want to delete?")) {
                            $.ajax({
                                type: 'POST',
                                url: 'sales/deletebyselection',
                                data: {
                                    saleIdArray: sale_id
                                },
                                success: function (data) {
                                    alert(data);
                                    //dt.rows({ page: 'current', selected: true }).deselect();
                                    dt.rows({
                                        page: 'current',
                                        selected: true
                                    }).remove().draw(false);
                                }
                            });
                        } else if (!sale_id.length)
                            alert('Nothing is selected!');
                    } else
                        alert('This feature is disable for demo!');
                }
            },
            {
                extend: 'colvis',
                text: '<i title="column visibility" class="fa fa-eye"></i>',
                columns: ':gt(0)'
            },
            ],
            drawCallback: function () {
                var api = this.api();
                datatable_sum(api, false);
            }
        });

        /* $('#sale-table tbody').on('click', 'tr', function () {
                 var id = this.id;
                 var index = $.inArray(id, selected);

                 if ( index === -1 ) {
                     selected.push( id );
                 } else {
                     selected.splice( index, 1 );
                 }

                 $(this).toggleClass('selected');
             } );*/

        function datatable_sum(dt_selector, is_calling_first) {
            if (dt_selector.rows('.selected').any() && is_calling_first) {
                var rows = dt_selector.rows('.selected').indexes();

                $(dt_selector.column(8).footer()).html(dt_selector.cells(rows, 8, {
                    page: 'current'
                }).data().sum().toFixed(2));
                $(dt_selector.column(11).footer()).html(dt_selector.cells(rows, 11, {
                    page: 'current'
                }).data().sum().toFixed(2));
                $(dt_selector.column(12).footer()).html(dt_selector.cells(rows, 12, {
                    page: 'current'
                }).data().sum().toFixed(2));
            } else {
                $(dt_selector.column(8).footer()).html(dt_selector.cells(null, 8, {
                    page: 'current'
                }).data().sum().toFixed(2));
                $(dt_selector.column(11).footer()).html(dt_selector.cells(null, 11, {
                    page: 'current'
                }).data().sum().toFixed(2));
                $(dt_selector.column(12).footer()).html(dt_selector.cells(null, 12, {
                    page: 'current'
                }).data().sum().toFixed(2));
            }
        }

        // sale_details_js included at the bottom of the file

        $(document).on('submit', '.payment-form', function (e) {
            var valid = true;

            // Validate multiple payment rows for 'Add Payment'
            $(this).find('.payment-row').each(function() {
                var received = parseFloat($(this).find('.received_amount').val()) || 0;
                var paying = parseFloat($(this).find('.paying_amount').val()) || 0;
                
                if (received < paying) {
                    alert('Paying amount cannot be bigger than received amount');
                    $(this).find('.paying_amount').val('');
                    valid = false;
                }
            });

            // Validate 'Edit Payment' (if applicable)
            var $editPayingStr = $('input[name="edit_paying_amount"]').val();
            var $editAmountStr = $('input[name="edit_amount"]').val();
            
            if ($editPayingStr !== undefined && $editAmountStr !== undefined) {
                var edit_paying = parseFloat($editPayingStr) || 0;
                var edit_amount = parseFloat($editAmountStr) || 0;
                if (edit_paying < edit_amount) {
                    alert('Paying amount cannot be bigger than received amount');
                    $('input[name="edit_amount"]').val('');
                    $(".change").text((edit_paying - edit_amount).toFixed(2));
                    valid = false;
                }
            }

            if (!valid) {
                e.preventDefault();
                return false;
            }

            $('#edit-payment select[name="edit_paid_by_id"]').prop('disabled', false);

            e.preventDefault();
            var formData = new FormData(this);
            $.ajax({
                type: "POST",
                url: $(this).attr('action'),
                data: formData,
                processData: false,
                contentType: false,
                success: function(data) {
                    $('#add-payment').modal('hide');
                    $('#edit-payment').modal('hide');
                    
                    if(data.message) {
                        alert(data.message);
                    }
                    $('#sale-table').DataTable().ajax.reload();
                    
                    // Refresh View Payment list if it's open
                    if ($("#view-payment").is(":visible") && current_sale_id) {
                        $('.get-payment[data-id="' + current_sale_id + '"]').click();
                    } else {
                        $('#view-payment').modal('hide');
                    }
                },
                error: function(data) {
                    var errors = data.responseJSON;
                    console.log(errors);
                }
            });
        });

        if (all_permission.indexOf("sales-delete") == -1)
            $('.buttons-delete').addClass('d-none');

        function confirmDelete() {
            if (confirm("Are you sure want to delete?")) {
                return true;
            }
            return false;
        }

        function confirmPaymentDelete() {
            if (confirm("Are you sure want to delete? If you delete this money will be refunded.")) {
                return true;
            }
            return false;
        }

    var payment_row_id = 0;
    function renderPaymentSection(row_id) {
        var total = parseFloat($('#add-payment input[name="balance"]').val()) || 0;
        var newly_paid = 0;
        $('#add-payment .paying_amount').each(function() {
            if($(this).val()) newly_paid += parseFloat($(this).val());
        });
        var remaining = (total - newly_paid).toFixed(2);
        if(remaining < 0) remaining = 0;

        var html = `
            <div class="payment-row border bg-white p-3 mb-3 position-relative" style="border-radius: 5px;" id="payment_row_${row_id}">
                ${row_id > 0 ? `<button type="button" class="btn btn-sm btn-danger remove-payment-btn position-absolute" data-id="${row_id}" style="top: 10px; right: 10px;" title="Remove"><i class="fa fa-times"></i></button>` : ''}
                <div class="row">
                    <div class="col-md-3 mt-1">
                        <label>Received Amount *</label>
                        <input type="number" name="received_amount[]" class="form-control received_amount payment_amount_check" value="${remaining}" required step="any">
                    </div>
                    <div class="col-md-3 mt-1">
                        <label>Paying Amount *</label>
                        <input type="number" name="paying_amount[]" class="form-control paying_amount payment_amount_check" value="${remaining}" required step="any">
                    </div>
                    <div class="col-md-3 mt-1">
                        <label>Payment Mode *</label>
                        <select name="paid_by_id_select[]" class="form-control paid_by_id_select" data-id="${row_id}" required>
                            <option value="1" selected>Cash</option>
                            <option value="8">UPI</option>
                            <option value="3">Credit Card</option>
                            <option value="4">Cheque</option>
                            <option value="2">Gift Card</option>
                            <option value="5">Paypal</option>
                            <option value="6">Deposit</option>
                            <?php if(isset($lims_reward_point_setting_data) && $lims_reward_point_setting_data->is_active): ?>
                                <option value="7">Points</option>
                            <?php endif; ?>
                        </select>
                    </div>
                    <div class="col-md-3 mt-1">
                        <label>Account</label>
                        <select name="account_id_select[]" class="form-control selectpicker account_id_select" required>
                            <?php $__currentLoopData = $lims_account_list; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $account): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                                <option value="<?php echo e($account->id); ?>" <?php echo e($account->is_default ? 'selected' : ''); ?>><?php echo e($account->name); ?></option>
                            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                        </select>
                        <input type="hidden" name="account_id[]" value="<?php echo e(optional($lims_account_list->where('is_default', true)->first())->id ?? 0); ?>">
                    </div>
                </div>
                <div class="row mt-2 payment-method-details" id="payment_details_${row_id}">
                    <div class="col-md-12 gift_card_container_${row_id}" style="display:none;">
                        <label> Gift Card *</label>
                        <select name="gift_card_id_select[]" class="form-control gift_card_id_select">
                            <option value="">Select Gift Card...</option>
                            <?php $__currentLoopData = $lims_gift_card_list; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $gift_card): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); ?>
                                <option value="<?php echo e($gift_card->id); ?>"><?php echo e($gift_card->card_no); ?></option>
                            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); ?>
                        </select>
                    </div>
                    <div class="col-md-12 cheque_container_${row_id}" style="display:none;">
                        <label>Cheque Number *</label>
                        <input type="text" name="cheque_no[]" class="form-control">
                    </div>
                </div>
                <div class="row mt-2">
                    <div class="col-md-12">
                        <label>Payment Note</label>
                        <textarea rows="2" class="form-control" name="payment_note[]"></textarea>
                    </div>
                </div>
            </div>
        `;
        $('#payment-section-container').append(html);

        $(`#payment_row_${row_id} .paid_by_id_select`).on('change', function() {
            var val = $(this).val();
            var id = $(this).data('id');
            var $card = $(this).closest('.payment-row');
            var $accountDropdown = $card.find('.account_id_select');

            $(`.gift_card_container_${id}`).hide();
            $(`.cheque_container_${id}`).hide();
            if(val == '2') $(`.gift_card_container_${id}`).show();
            else if(val == '4') $(`.cheque_container_${id}`).show();

            if(val == '8') { // UPI
                $accountDropdown.val('4'); 
            } else if(val == '1') { // Cash
                $accountDropdown.val('<?php echo e(optional($lims_account_list->where('is_default', true)->first())->id ?? 0); ?>');
            }
            $accountDropdown.selectpicker('refresh');
            $card.find('input[name="account_id[]"]').val($accountDropdown.val());
        });

        $(`#payment_row_${row_id} .account_id_select`).on('change', function() {
            $(this).closest('.payment-row').find('input[name="account_id[]"]').val($(this).val());
        });
        
        $(`#payment_row_${row_id} .selectpicker`).selectpicker('refresh');
        
        if ($('#payment-section-container .payment-row').length >= 1) {
            $('#add-more-payment-container').show();
        }
    }

    function calculatePOSSummary() {
        var newly_paid = 0;
        $('#add-payment .paying_amount').each(function() {
            if($(this).val()) newly_paid += parseFloat($(this).val());
        });
        var total = parseFloat($('#add-payment input[name="balance"]').val()) || 0;
        var remaining = (total - newly_paid).toFixed(2);
        
        $('#payment_done_text').text(newly_paid.toFixed(2));
        $('#finalize_due_amount_text').text(remaining);
        $('#finalize_due_amount_val').val(remaining);

        if (remaining > 0) {
            $('#finalize_due_amount_text').removeClass('text-success').addClass('text-danger');
        } else {
            $('#finalize_due_amount_text').removeClass('text-danger').addClass('text-success');
        }
    }

    $(document).on('click', '#add-more-payment-btn', function() {
        payment_row_id++;
        renderPaymentSection(payment_row_id);
        calculatePOSSummary();
    });

    $(document).on('click', '.remove-payment-btn', function() {
        var id = $(this).data('id');
        $(`#payment_row_${id}`).remove();
        calculatePOSSummary();
    });

    $(document).on('input', '.payment_amount_check', function() {
        calculatePOSSummary();
    });

    <?php if(session('open_payment_modal_for_sale')): ?>
    $(document).ready(function() {
        var checkExist_add_payment = setInterval(function() {
            var btn = $('.add-payment[data-id="<?php echo e(session('open_payment_modal_for_sale')); ?>"]');
            if (btn.length) {
                btn.click();
                clearInterval(checkExist_add_payment);
            }
        }, 500);
        
        setTimeout(function() {
            clearInterval(checkExist_add_payment);
        }, 10000);
    });
    <?php endif; ?>

    $(document).on('click', '.change-status', function() {
        var id = $(this).data('id');
        var status = $(this).data('status');
        var token = '<?php echo e(csrf_token()); ?>';
        if (confirm("Are you sure you want to change the status?")) {
            $.ajax({
                type: "POST",
                url: "<?php echo e(route('sales.change-status')); ?>",
                data: {
                    id: id,
                    status: status,
                    _token: token
                },
                success: function(data) {
                    alert(data.message);
                    $('#sale-table').DataTable().ajax.reload();
                }
            });
        }
    });
    </script>
    <script type="text/javascript" src="https://js.stripe.com/v3/"></script>
    @include('sale.sale_details_js')
<?php $__env->stopPush(); ?>