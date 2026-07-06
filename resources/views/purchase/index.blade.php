@extends('layout.main') @section('content')
    @if(session()->has('message'))
        <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('message') }}</div>
    @endif
    @if(session()->has('not_permitted'))
        <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
    @endif

    <section>
        <div class="container-fluid">
            <div class="card">
                <div class="card-header mt-2">
                    <h3 class="text-center">Purchase List</h3>
                </div>
                {!! Form::open(['route' => 'purchases.index', 'method' => 'get']) !!}
                <div class="row mb-3">
                    <div class="col-md-4 offset-md-2 mt-3">
                        <div class="form-group row">
                            <label class="d-tc mt-2"><strong>Choose Your Date</strong> &nbsp;</label>
                            <div class="d-tc">
                                <div class="input-group">
                                    <input type="text" class="daterangepicker-field form-control"
                                        value="{{$starting_date}} To {{$ending_date}}" required />
                                    <input type="hidden" name="starting_date" value="{{$starting_date}}" />
                                    <input type="hidden" name="ending_date" value="{{$ending_date}}" />
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4 mt-3 @if(\Auth::user()->role_id > 2){{'d-none'}}@endif">
                        <div class="form-group row">
                            <label class="d-tc mt-2"><strong>Choose Warehouse</strong> &nbsp;</label>
                            <div class="d-tc">
                                <select id="warehouse_id" name="warehouse_id" class="selectpicker form-control"
                                    data-live-search="true" data-live-search-style="begins">
                                    <option value="0">All Warehouse</option>
                                    @foreach($lims_warehouse_list as $warehouse)
                                        @if($warehouse->id == $warehouse_id)
                                            <option selected value="{{$warehouse->id}}">{{$warehouse->name}}</option>
                                        @else
                                            <option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
                                        @endif
                                    @endforeach
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-2 mt-3">
                        <div class="form-group">
                            <button class="btn btn-primary" id="filter-btn" type="submit">submit</button>
                        </div>
                    </div>
                </div>
                {!! Form::close() !!}
            </div>
            @if(in_array("purchases-add", $all_permission))
                <a href="{{route('purchases.create')}}" class="btn btn-info"><i class="dripicons-plus"></i>
                    Add Purchase</a>&nbsp;
                <a href="{{url('purchases/purchase_by_csv')}}" class="btn btn-primary"><i class="dripicons-copy"></i>
                    Import Purchase</a>
            @endif
        </div>
        <div class="table-responsive">
            <table id="purchase-table" class="table purchase-list" style="width: 100%">
                <thead>
                    <tr>
                        <th class="not-exported"></th>
                        <th>Date</th>
                        <th>reference</th>
                        <th>Supplier</th>
                        <th>Purchase Status</th>
                        <th>Attachment</th>
                        <th>grand total</th>
                        <th>Paid</th>
                        <th>Due</th>
                        <th>Payment Status</th>
                        <th class="not-exported">action</th>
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
                </tfoot>
            </table>
        </div>
    </section>

    <div id="purchase-details" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
        class="modal fade text-left">
        <div role="document" class="modal-dialog">
            <div class="modal-content">
                <div class="container mt-3 pb-2 border-bottom">
                    <div class="row">
                        <div class="col-md-6 d-print-none">
                            <button id="print-btn" type="button" class="btn btn-default btn-sm"><i
                                    class="dripicons-print"></i> Print</button>
                        </div>
                        <div class="col-md-6 d-print-none">
                            <button type="button" id="close-btn" data-dismiss="modal" aria-label="Close" class="close"><span
                                    aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                        </div>
                        <div class="col-md-12">
                            <h3 id="exampleModalLabel" class="modal-title text-center container-fluid">
                                {{$general_setting->site_title}}
                            </h3>
                        </div>
                        <div class="col-md-12 text-center">
                            <i style="font-size: 15px;">Purchase Details</i>
                        </div>
                    </div>
                </div>
                <div id="purchase-content" class="modal-body"></div>
                <br>
                <table class="table table-bordered product-purchase-list">
                    <thead>
                        <th>#</th>
                        <th>product</th>
                        <th>Batch No</th>
                        <th>Qty</th>
                        <th>Unit Cost</th>
                        <th>Tax</th>
                        <th>Discount</th>
                        <th>Subtotal</th>
                    </thead>
                    <tbody>
                    </tbody>
                </table>
                <div id="purchase-footer" class="modal-body"></div>
            </div>
        </div>
    </div>

    <div id="view-payment" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
        class="modal fade text-left">
        <div role="document" class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 id="exampleModalLabel" class="modal-title">All Payment</h5>
                    <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span aria-hidden="true"><i
                                class="dripicons-cross"></i></span></button>
                </div>
                <div class="modal-body">
                    <table class="table table-hover payment-list">
                        <thead>
                            <tr>
                                <th>date</th>
                                <th>Reference No</th>
                                <th>Account</th>
                                <th>Amount</th>
                                <th>Paid By</th>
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
                    {!! Form::open(['route' => 'purchase.add-payment', 'method' => 'post', 'files' => true, 'class' => 'payment-form']) !!}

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

                    <input type="hidden" name="purchase_id">

                    <button type="submit" class="btn btn-primary">submit</button>
                    {{ Form::close() }}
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
                    {!! Form::open(['route' => 'purchase.update-payment', 'method' => 'post', 'class' => 'payment-form']) !!}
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
                            <label>Paid By</label>
                            <select name="edit_paid_by_id" class="form-control selectpicker">
                                <option value="1">Cash</option>
                                <option value="8">UPI</option>
                                <option value="2">Bank Transfer</option>
                                <option value="3">Credit Card</option>
                                <option value="4">Cheque</option>
                            </select>
                        </div>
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
                    <div id="edit-bankxfer">
                        <div class="form-group">
                            <label>Reference No *</label>
                            <input type="text" name="edit_bank_ref_no" class="form-control">
                        </div>
                    </div>
                    <div class="form-group">
                        <label> Account</label>
                        <select class="form-control selectpicker" name="account_id">
                            @foreach($lims_account_list as $account)
                                <option value="{{$account->id}}">{{$account->name}} [{{$account->account_no}}]</option>
                            @endforeach
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Payment Note</label>
                        <textarea rows="3" class="form-control" name="edit_payment_note"></textarea>
                    </div>

                    <input type="hidden" name="payment_id">

                    <button type="submit" class="btn btn-primary">update</button>
                    {{ Form::close() }}
                </div>
            </div>
        </div>
    </div>



@endsection



@push('scripts')
    <script type="text/javascript">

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

        $("ul#purchase").siblings('a').attr('aria-expanded', 'true');
        $("ul#purchase").addClass("show");
        $("ul#purchase #purchase-list-menu").addClass("active");

        var public_key = <?php echo json_encode($lims_pos_setting_data->stripe_public_key) ?>;
        var all_permission = <?php echo json_encode($all_permission) ?>;

        var purchase_id = [];
        var user_verified = <?php echo json_encode(env('USER_VERIFIED')) ?>;

        $.ajaxSetup({
            headers: {
                'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
            }
        });

        function confirmDelete() {
            if (confirm("Are you sure want to delete?")) {
                return true;
            }
            return false;
        }

        function confirmDeletePayment() {
            if (confirm("Are you sure want to delete? If you delete this money will be refunded")) {
                return true;
            }
            return false;
        }

        $(document).on("click", "tr.purchase-link td:not(:first-child, :last-child)", function (event) {
            if ($(event.target).closest('a').length) return;
            var purchase = $(this).parent().data('purchase');
            purchaseDetails(purchase);
        });

        $(document).on("click", ".view", function () {
            var purchase = $(this).parent().parent().parent().parent().parent().data('purchase');
            purchaseDetails(purchase);
        });

        $("#print-btn").on("click", function () {
            var divContents = document.getElementById("purchase-details").innerHTML;
            var a = window.open('');
            a.document.write('<html>');
            a.document.write('<head><style>body{font-family: sans-serif;line-height: 1.15;-webkit-text-size-adjust: 100%;}.d-print-none{display:none}.text-center{text-align:center}.row{width:100%;margin-right: -15px;margin-left: -15px;}.col-md-12{width:100%;display:block;padding: 5px 15px;}.col-md-6{width: 50%;float:left;padding: 5px 15px;}table{width:100%;margin-top:30px;}th{text-aligh:left;}td{padding:10px}table, th, td{border: 1px solid black; border-collapse: collapse;}</style><style>@media print {.modal-dialog { max-width: 1000px;} }</style></head>');
            a.document.write('<body >');
            a.document.write(divContents);
            a.document.write('</body></html>');
            a.document.close();
            setTimeout(function () { a.close(); }, 10);
            a.print();
        });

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
                            <option value="2">Bank Transfer</option>
                            <option value="3">Credit Card</option>
                            <option value="4">Cheque</option>
                        </select>
                    </div>
                    <div class="col-md-3 mt-1">
                        <label>Account</label>
                        <select name="account_id_select[]" class="form-control selectpicker account_id_select" required>
                            @foreach($lims_account_list as $account)
                                <option value="{{$account->id}}" {{$account->is_default ? 'selected' : ''}}>{{$account->name}}</option>
                            @endforeach
                        </select>
                        <input type="hidden" name="account_id[]" value="{{optional($lims_account_list->where('is_default', true)->first())->id ?? 0}}">
                    </div>
                </div>
                <div class="row mt-2 payment-method-details" id="payment_details_${row_id}">
                    <div class="col-md-12 bank_ref_container_${row_id}" style="display:none;">
                        <label>Reference No *</label>
                        <input type="text" name="bank_ref_no[]" class="form-control">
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

            $(`.bank_ref_container_${id}`).hide();
            $(`.cheque_container_${id}`).hide();
            if(val == '2') $(`.bank_ref_container_${id}`).show();
            else if(val == '4') $(`.cheque_container_${id}`).show();

            if(val == '8') { // UPI
                $accountDropdown.val('4'); 
            } else if(val == '1') { // Cash
                $accountDropdown.val('{{ optional($lims_account_list->where('is_default', true)->first())->id ?? 0 }}');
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

    function calculatePurchaseSummary() {
        var newly_paid = 0;
        $('#add-payment .paying_amount').each(function() {
            var val = parseFloat($(this).val()) || 0;
            newly_paid += val;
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
        calculatePurchaseSummary();
    });

    $(document).on('click', '.remove-payment-btn', function() {
        var id = $(this).data('id');
        $(`#payment_row_${id}`).remove();
        calculatePurchaseSummary();
    });

    $(document).on('input', '.payment_amount_check', function() {
        calculatePurchaseSummary();
    });

        $(document).on("click", "table.purchase-list tbody .add-payment", function (event) {
            rowindex = $(this).closest('tr').index();
            var purchase_id = $(this).data('id').toString();
            var balance = $(this).closest('tr').find('td:nth-child(9)').text();
            balance = parseFloat(balance.replace(/,/g, ''));
            
            $('#add-payment input[name="balance"]').val(balance);
            $('#add-payment input[name="purchase_id"]').val(purchase_id);

            $('#payment-section-container').empty();
            payment_row_id = 0;
            renderPaymentSection(payment_row_id);
            calculatePurchaseSummary();
        });

        $(document).on("click", "table.purchase-list tbody .get-payment", function (event) {
            var id = $(this).data('id').toString();
            $.get('purchases/getpayment/' + id, function (data) {
                $(".payment-list tbody").remove();
                var newBody = $("<tbody>");
                payment_date = data[0];
                payment_reference = data[1];
                paid_amount = data[2];
                paying_method = data[3];
                payment_id = data[4];
                payment_note = data[5];
                cheque_no = data[6];
                change = data[7];
                paying_amount = data[8];
                account_name = data[9];
                account_id = data[10];
                bank_ref_no = data[11];

                $.each(payment_date, function (index) {
                    var newRow = $("<tr>");
                    var cols = '';

                    cols += '<td>' + payment_date[index] + '</td>';
                    cols += '<td>' + payment_reference[index] + '</td>';
                    cols += '<td>' + account_name[index] + '</td>';
                    cols += '<td>' + paid_amount[index] + '</td>';
                    cols += '<td>' + paying_method[index] + '</td>';
                    cols += '<td><div class="btn-group"><button type="button" class="btn btn-default dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Action<span class="caret"></span><span class="sr-only">Toggle Dropdown</span></button><ul class="dropdown-menu edit-options dropdown-menu-right dropdown-default" user="menu"><li><button type="button" class="btn btn-link edit-btn" data-id="' + payment_id[index] + '" data-clicked=false data-toggle="modal" data-target="#edit-payment"><i class="dripicons-document-edit"></i> Edit</button></li><li class="divider"></li>{{ Form::open(['route' => 'purchase.delete-payment', 'method' => 'post']) }}<li><input type="hidden" name="id" value="' + payment_id[index] + '" /> <button type="submit" class="btn btn-link" onclick="return confirmDeletePayment()"><i class="dripicons-trash"></i> Delete</button></li>{{ Form::close() }}</ul></div></td>'
                    newRow.append(cols);
                    newBody.append(newRow);
                    $("table.payment-list").append(newBody);
                });
                $('#view-payment').modal('show');
            });
        });

        $(document).on("click", "table.payment-list .edit-btn", function (event) {
            $(".edit-btn").attr('data-clicked', true);
            $(".card-element").hide();
            $("#edit-cheque").hide();
            $("#edit-bankxfer").hide();
            $('#edit-payment select[name="edit_paid_by_id"]').prop('disabled', false);
            var id = $(this).data('id').toString();
            $.each(payment_id, function (index) {
                if (payment_id[index] == parseFloat(id)) {
                    $('input[name="payment_id"]').val(payment_id[index]);
                    $('#edit-payment select[name="account_id"]').val(account_id[index]);
                    if (paying_method[index] == 'Cash')
                        $('select[name="edit_paid_by_id"]').val(1);
                    else if (paying_method[index] == 'Credit Card') {
                        $('select[name="edit_paid_by_id"]').val(3);
                        $.getScript("public/vendor/stripe/checkout.js");
                        $(".card-element").show();
                        $("#edit-cheque").hide();
                        $("#edit-bankxfer").hide();
                        $('#edit-payment select[name="edit_paid_by_id"]').prop('disabled', true);
                    }
                    else if (paying_method[index] == 'Bank Transfer') {
                        $('select[name="edit_paid_by_id"]').val(2);
                        $("#edit-bankxfer").show();
                        $('input[name="edit_bank_ref_no"]').val(bank_ref_no[index]);
                        $('input[name="edit_bank_ref_no"]').attr('required', true);
                    }
                    else {
                        $('select[name="edit_paid_by_id"]').val(4);
                        $("#edit-cheque").show();
                        $('input[name="edit_cheque_no"]').val(cheque_no[index]);
                        $('input[name="edit_cheque_no"]').attr('required', true);
                    }
                    $('input[name="edit_date"]').val(payment_date[index]);
                    $("#payment_reference").html(payment_reference[index]);
                    $('input[name="edit_amount"]').val(paid_amount[index]);
                    $('input[name="edit_paying_amount"]').val(paying_amount[index]);
                    $('.change').text(change[index]);
                    $('textarea[name="edit_payment_note"]').val(payment_note[index]);
                    return false;
                }
            });
            $('.selectpicker').selectpicker('refresh');
            $('#view-payment').modal('hide');
        });

        $('select[name="edit_paid_by_id"]').on("change", function () {
            var id = $('select[name="edit_paid_by_id"]').val();
            $('input[name="edit_cheque_no"]').attr('required', false);
            $('input[name="bank_ref_no"]').attr('required', false);
            $(".payment-form").off("submit");
            if (id == 3) {
                $(".edit-btn").attr('data-clicked', true);
                $.getScript("public/vendor/stripe/checkout.js");
                $(".card-element").show();
                $("#edit-cheque").hide();
                $("#edit-bankxfer").hide();
            } else if (id == 2) {
                $("#edit-bankxfer").show();
                $(".card-element").hide();
                $("#edit-cheque").hide();
                $('input[name="edit_bank_ref_no"]').attr('required', true);
            } else if (id == 4) {
                $("#edit-cheque").show();
                $(".card-element").hide();
                $("#edit-bankxfer").hide();
                $('input[name="edit_cheque_no"]').attr('required', true);
            } else {
                $(".card-element").hide();
                $("#edit-cheque").hide();
                $("#edit-bankxfer").hide();
            }

            var $accountDropdown = $('#edit-payment select[name="account_id"]');
            if (id == '8') { // UPI
                $accountDropdown.val('4');
            } else if (id == '1') { // Cash
                $accountDropdown.val('{{ optional($lims_account_list->where('is_default', true)->first())->id ?? 0 }}');
            }
            $accountDropdown.selectpicker('refresh');
        });

        $('input[name="edit_amount"]').on("input", function () {
            if ($(this).val() > parseFloat($('input[name="edit_paying_amount"]').val())) {
                alert('Paying amount cannot be bigger than recieved amount');
                $(this).val('');
            }
            $(".change").text(parseFloat($('input[name="edit_paying_amount"]').val() - $(this).val()).toFixed(2));
        });

        $('input[name="edit_paying_amount"]').on("input", function () {
            $(".change").text(parseFloat($(this).val() - $('input[name="edit_amount"]').val()).toFixed(2));
        });

        dataTable();

        function dataTable() {
            var starting_date = $("input[name=starting_date]").val();
            var ending_date = $("input[name=ending_date]").val();
            var warehouse_id = $("#warehouse_id").val();
            $('#purchase-table').DataTable({
                "processing": true,
                "serverSide": true,
                "ajax": {
                    url: "purchases/purchase-data",
                    data: {
                        all_permission: all_permission,
                        starting_date: starting_date,
                        ending_date: ending_date,
                        warehouse_id: warehouse_id
                    },
                    dataType: "json",
                    type: "post",
                    /*success:function(data){
                        console.log(data);
                    }*/
                },
                "createdRow": function (row, data, dataIndex) {
                    $(row).addClass('purchase-link');
                    $(row).attr('data-purchase', data['purchase']);
                },
                "columns": [
                    { "data": "key" },
                    { "data": "date" },
                    { "data": "reference_no" },
                    { "data": "supplier" },
                    { "data": "purchase_status" },
                    { "data": "document" },
                    { "data": "grand_total" },
                    { "data": "paid_amount" },
                    { "data": "due" },
                    { "data": "payment_status" },
                    { "data": "options" },
                ],
                'language': {
                    /*'searchPlaceholder': "Type date or purchase reference...",*/
                    'lengthMenu': '_MENU_ records per page',
                    "info": '<small>Showing _START_ - _END_ (_TOTAL_)</small>',
                    "search": 'Search',
                    'paginate': {
                        'previous': '<i class="dripicons-chevron-left"></i>',
                        'next': '<i class="dripicons-chevron-right"></i>'
                    }
                },
                order: [['1', 'desc']],
                'columnDefs': [
                    {
                        "orderable": false,
                        'targets': [0, 3, 4, 7, 8, 9]
                    },
                    {
                        'render': function (data, type, row, meta) {
                            if (type === 'display') {
                                data = '<div class="checkbox"><input type="checkbox" class="dt-checkboxes"><label></label></div>';
                            }

                            return data;
                        },
                        'checkboxes': {
                            'selectRow': true,
                            'selectAllRender': '<div class="checkbox"><input type="checkbox" class="dt-checkboxes"><label></label></div>'
                        },
                        'targets': [0]
                    }
                ],
                'select': { style: 'multi', selector: 'td:first-child' },
                'lengthMenu': [[10, 25, 50, -1], [10, 25, 50, "All"]],
                dom: '<"row"lfB>rtip',
                buttons: [
                    {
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
                            columns: ':visible:not(.not-exported)',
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
                            columns: ':visible:not(.not-exported)',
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
                                purchase_id.length = 0;
                                $(':checkbox:checked').each(function (i) {
                                    if (i) {
                                        var purchase = $(this).closest('tr').data('purchase');
                                        purchase_id[i - 1] = purchase[3];
                                    }
                                });
                                if (purchase_id.length && confirm("Are you sure want to delete?")) {
                                    $.ajax({
                                        type: 'POST',
                                        url: 'purchases/deletebyselection',
                                        data: {
                                            purchaseIdArray: purchase_id
                                        },
                                        success: function (data) {
                                            alert(data);
                                            //dt.rows({ page: 'current', selected: true }).deselect();
                                            dt.rows({ page: 'current', selected: true }).remove().draw(false);
                                        }
                                    });
                                }
                                else if (!purchase_id.length)
                                    alert('Nothing is selected!');
                            }
                            else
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

        }

        function datatable_sum(dt_selector, is_calling_first) {
            if (dt_selector.rows('.selected').any() && is_calling_first) {
                var rows = dt_selector.rows('.selected').indexes();

                $(dt_selector.column(5).footer()).html(dt_selector.cells(rows, 5, { page: 'current' }).data().sum().toFixed(2));
                $(dt_selector.column(6).footer()).html(dt_selector.cells(rows, 6, { page: 'current' }).data().sum().toFixed(2));
                $(dt_selector.column(7).footer()).html(dt_selector.cells(rows, 7, { page: 'current' }).data().sum().toFixed(2));
            }
            else {
                $(dt_selector.column(5).footer()).html(dt_selector.column(5, { page: 'current' }).data().sum().toFixed(2));
                $(dt_selector.column(6).footer()).html(dt_selector.column(6, { page: 'current' }).data().sum().toFixed(2));
                $(dt_selector.column(7).footer()).html(dt_selector.column(7, { page: 'current' }).data().sum().toFixed(2));
            }
        }

        function purchaseDetails(purchase) {
            var htmltext = '<strong>Date: </strong>' + purchase[0] + '<br><strong>reference: </strong>' + purchase[1] + '<br><strong>Purchase Status: </strong>' + purchase[2] + '<br><br><div class="row"><div class="col-md-6"><strong>From:</strong><br>' + purchase[4] + '<br>' + purchase[5] + '<br>' + purchase[6] + '</div><div class="col-md-6"><div class="float-right"><strong>To:</strong><br>' + purchase[7] + '<br>' + purchase[8] + '<br>' + purchase[9] + '<br>' + purchase[10] + '<br>' + purchase[11] + '<br>' + purchase[12] + '</div></div></div>';

            $.get('purchases/product_purchase/' + purchase[3], function (data) {
                $(".product-purchase-list tbody").remove();
                var name_code = data[0];
                var qty = data[1];
                var unit_code = data[2];
                var tax = data[3];
                var tax_rate = data[4];
                var discount = data[5];
                var subtotal = data[6];
                var batch_no = data[7];
                var newBody = $("<tbody>");
                $.each(name_code, function (index) {
                    var newRow = $("<tr>");
                    var cols = '';
                    cols += '<td><strong>' + (index + 1) + '</strong></td>';
                    cols += '<td>' + name_code[index] + '</td>';
                    cols += '<td>' + batch_no[index] + '</td>';
                    cols += '<td>' + qty[index] + ' ' + unit_code[index] + '</td>';
                    cols += '<td>' + (subtotal[index] / qty[index]) + '</td>';
                    cols += '<td>' + tax[index] + '(' + tax_rate[index] + '%)' + '</td>';
                    cols += '<td>' + discount[index] + '</td>';
                    cols += '<td>' + subtotal[index] + '</td>';
                    newRow.append(cols);
                    newBody.append(newRow);
                });

                var newRow = $("<tr>");
                cols = '';
                cols += '<td colspan=5><strong>Total:</strong></td>';
                cols += '<td>' + purchase[13] + '</td>';
                cols += '<td>' + purchase[14] + '</td>';
                cols += '<td>' + purchase[15] + '</td>';
                newRow.append(cols);
                newBody.append(newRow);

                var newRow = $("<tr>");
                cols = '';
                cols += '<td colspan=7><strong>Order Tax:</strong></td>';
                cols += '<td>' + purchase[16] + '(' + purchase[17] + '%)' + '</td>';
                newRow.append(cols);
                newBody.append(newRow);

                var newRow = $("<tr>");
                cols = '';
                cols += '<td colspan=7><strong>Order Discount:</strong></td>';
                cols += '<td>' + purchase[18] + '</td>';
                newRow.append(cols);
                newBody.append(newRow);

                var newRow = $("<tr>");
                cols = '';
                cols += '<td colspan=7><strong>Shipping Cost:</strong></td>';
                cols += '<td>' + purchase[19] + '</td>';
                newRow.append(cols);
                newBody.append(newRow);

                var newRow = $("<tr>");
                cols = '';
                cols += '<td colspan=7><strong>grand total:</strong></td>';
                cols += '<td>' + purchase[20] + '</td>';
                newRow.append(cols);
                newBody.append(newRow);

                var newRow = $("<tr>");
                cols = '';
                cols += '<td colspan=7><strong>Paid Amount:</strong></td>';
                cols += '<td>' + purchase[21] + '</td>';
                newRow.append(cols);
                newBody.append(newRow);

                var newRow = $("<tr>");
                cols = '';
                cols += '<td colspan=7><strong>Due:</strong></td>';
                cols += '<td>' + (purchase[20] - purchase[21]) + '</td>';
                newRow.append(cols);
                newBody.append(newRow);

                $("table.product-purchase-list").append(newBody);
            });

            var htmlfooter = '<p><strong>Note:</strong> ' + purchase[22] + '</p><strong>Created By:</strong><br>' + purchase[23] + '<br>' + purchase[24];

            $('#purchase-content').html(htmltext);
            $('#purchase-footer').html(htmlfooter);
            $('#purchase-details').modal('show');
        }

        $(document).on('submit', '.payment-form', function (e) {
            if ($('input[name="paying_amount"]').val() < parseFloat($('#amount').val())) {
                alert('Paying amount cannot be bigger than recieved amount');
                $('input[name="amount"]').val('');
                $(".change").text(parseFloat($('input[name="paying_amount"]').val() - $('#amount').val()).toFixed(2));
                e.preventDefault();
            }
            else if ($('input[name="edit_paying_amount"]').val() < parseFloat($('input[name="edit_amount"]').val())) {
                alert('Paying amount cannot be bigger than recieved amount');
                $('input[name="edit_amount"]').val('');
                $(".change").text(parseFloat($('input[name="edit_paying_amount"]').val() - $('input[name="edit_amount"]').val()).toFixed(2));
                e.preventDefault();
            }

            $('#edit-payment select[name="edit_paid_by_id"]').prop('disabled', false);
        });

        if (all_permission.indexOf("purchases-delete") == -1)
            $('.buttons-delete').addClass('d-none');


    </script>

    <script type="text/javascript" src="https://js.stripe.com/v3/"></script>
@endpush