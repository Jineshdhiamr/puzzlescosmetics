@extends('layout.main') @section('content')
@if(session()->has('message'))
  <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{!! session()->get('message') !!}</div>
@endif
@if(session()->has('not_permitted'))
  <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
@endif


<style>
    .card {
        border-radius: 24px;
        border: none;
        box-shadow: 0 10px 40px rgba(0,0,0,0.04);
        margin-top: 2rem;
    }
    .btn-info {
        background: #4f46e5;
        border: none;
        padding: 0.75rem 1.5rem;
        border-radius: 12px;
        font-weight: 600;
        box-shadow: 0 4px 6px -1px rgba(79, 70, 229, 0.2);
        transition: all 0.3s;
    }
    .btn-info:hover {
        background: #4338ca;
        transform: translateY(-2px);
        box-shadow: 0 10px 15px -3px rgba(79, 70, 229, 0.3);
    }
    .table thead th {
        background: #f8fafc;
        color: #64748b;
        font-weight: 700;
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 0.05em;
        border: none !important;
        padding: 1.25rem 1rem !important;
    }
    .table tbody td {
        padding: 1.25rem 1rem !important;
        vertical-align: middle;
        border-bottom: 1px solid #f1f5f9;
        color: #334155;
        font-weight: 500;
    }
    .grand-total {
        font-weight: 700 !important;
        color: #1e293b !important;
    }
    .badge-status {
        padding: 0.5rem 1rem;
        border-radius: 8px;
        font-weight: 700;
        font-size: 0.75rem;
        text-transform: uppercase;
    }
    .modal-content {
        border-radius: 24px;
        border: none;
        box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
    }
    .modal-header {
        border-bottom: 1px solid #f1f5f9;
        padding: 1.5rem 2rem;
    }
    .modal-title {
        font-weight: 800;
        color: #1e293b;
    }
    .modal-body {
        padding: 2rem;
    }
</style>

<section>
    <div class="container-fluid">
        <div class="card">
            <div class="card-header bg-white pt-4 px-4 border-0">
                <div class="d-flex justify-content-between align-items-center">
                    <h3 class="font-weight-bold text-dark m-0">Purchase Returns</h3>
                    @if(in_array("purchase-return-add", $all_permission))
                        <a href="{{route('return-purchase.create')}}" class="btn btn-info shadow-sm"><i class="dripicons-plus mr-1"></i> Add Return</a>
                    @endif
                </div>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table id="return-table" class="table return-list" style="width: 100%">
                        <thead>
                            <tr>
                                <th class="not-exported"></th>
                                <th>Date</th>
                                <th>Reference</th>
                                <th>Warehouse</th>
                                <th>Supplier</th>
                                <th>Account</th>
                                <th>Grand Total</th>
                                <th class="not-exported">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach($lims_return_all as $key=>$return)
                            <?php
                                $supplier = $return->supplier;
                                if(!$supplier)
                                    $supplier = new App\Supplier();
                                $account = DB::table('accounts')->find($return->account_id);
                            ?>
                            <tr class="return-link" data-return='["{{date($general_setting->date_format, strtotime($return->created_at->toDateString()))}}", "{{$return->reference_no}}", "{{$return->warehouse->name}}", "{{$return->warehouse->phone}}", "{{$return->warehouse->address}}", "{{$supplier->name}}", "{{$supplier->company_name}}","{{$supplier->email}}", "{{$supplier->phone_number}}", "{{$supplier->address}}", "{{$supplier->city}}", "{{$return->id}}", "{{$return->total_tax}}", "{{$return->total_discount}}", "{{$return->total_cost}}", "{{$return->order_tax}}", "{{$return->order_tax_rate}}", "{{$return->grand_total}}", "{{$return->return_note}}", "{{$return->staff_note}}", "{{$return->user->name}}", "{{$return->user->email}}"]'>
                                <td>{{$key}}</td>
                                <td>{{ date($general_setting->date_format, strtotime($return->created_at->toDateString())) . ' '. $return->created_at->toTimeString() }}</td>
                                <td><span class="badge badge-light font-weight-bold px-3 py-2" style="border-radius: 6px;">{{ $return->reference_no }}</span></td>
                                <td>{{ $return->warehouse->name }}</td>
                                <td>{{ $supplier->name }}</td>
                                <td>{{ $account ? $account->name : 'N/A' }}</td>
                                <td class="grand-total">₹ {{ number_format($return->grand_total, 2) }}</td>
                                <td>
                                    <div class="btn-group">
                                        <button type="button" class="btn btn-default btn-sm dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                            <i class="dripicons-dots-3"></i>
                                        </button>
                                        <ul class="dropdown-menu edit-options dropdown-menu-right dropdown-default" user="menu">
                                            <li>
                                                <button type="button" class="btn btn-link view"><i class="fa fa-eye mr-2"></i> View Details</button>
                                            </li>
                                            @if(in_array("purchase-return-edit", $all_permission))
                                            <li>
                                                <a href="{{ route('return-purchase.edit', $return->id) }}" class="btn btn-link"><i class="dripicons-document-edit mr-2"></i> Edit Return</a>
                                            </li>
                                            @endif
                                            <li class="divider"></li>
                                            @if(in_array("purchase-return-delete", $all_permission))
                                            {{ Form::open(['route' => ['return-purchase.destroy', $return->id], 'method' => 'DELETE'] ) }}
                                            <li>
                                                <button type="submit" class="btn btn-link text-danger" onclick="return confirmDelete()"><i class="dripicons-trash mr-2"></i> Delete</button>
                                            </li>
                                            {{ Form::close() }}
                                            @endif
                                        </ul>
                                    </div>
                                </td>
                            </tr>
                            @endforeach
                        </tbody>
                        <tfoot class="tfoot active">
                            <th></th>
                            <th>Total</th>
                            <th></th>
                            <th></th>
                            <th></th>
                            <th></th>
                            <th class="grand-total"></th>
                            <th></th>
                        </tfoot>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <!-- Details Modal -->
    <div id="return-details" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
        <div role="document" class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header border-0 pb-0">
                    <div class="d-flex justify-content-between align-items-center w-100">
                        <h4 class="modal-title font-weight-bold"><i class="dripicons-information mr-2 text-indigo"></i> Return Details</h4>
                        <div class="d-flex align-items-center">
                            <button id="print-btn" type="button" class="btn btn-light btn-sm mr-2 shadow-sm border"><i class="dripicons-print mr-1"></i> Print</button>
                            <button type="button" data-dismiss="modal" aria-label="Close" class="close p-2"><span aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                        </div>
                    </div>
                </div>
                <div class="modal-body pt-4">
                    <div id="return-content" class="mb-4">
                        <!-- Content injected via JS -->
                    </div>
                    
                    <div class="table-responsive rounded-xl border">
                        <table class="table product-return-list m-0">
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>Product</th>
                                    <th>Batch No</th>
                                    <th>Qty</th>
                                    <th>Unit Cost</th>
                                    <th>Tax</th>
                                    <th>Discount</th>
                                    <th class="text-right">Subtotal</th>
                                </tr>
                            </thead>
                            <tbody>
                            </tbody>
                        </table>
                    </div>
                    <div id="return-footer" class="mt-4 pt-3 border-top">
                        <!-- Footer injected via JS -->
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>


@endsection

@push('scripts')
<script type="text/javascript">
    $("ul#return").siblings('a').attr('aria-expanded','true');
    $("ul#return").addClass("show");
    $("ul#return #purchase-return-menu").addClass("active");

    var all_permission = <?php echo json_encode($all_permission) ?>;
    var return_id = [];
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

    $("tr.return-link td:not(:first-child, :last-child)").on("click", function(){
        var returns = $(this).parent().data('return');
        returnDetails(returns);
    });

    $(".view").on("click", function(){
        var returns = $(this).parent().parent().parent().parent().parent().data('return');
        returnDetails(returns);
    });

    $("#print-btn").on("click", function(){
        var divContents = document.getElementById("return-details").innerHTML;
        var a = window.open('');
        a.document.write('<html>');
        a.document.write('<head><style>body{font-family: sans-serif;line-height: 1.15;-webkit-text-size-adjust: 100%;}.d-print-none{display:none}.text-center{text-align:center}.row{width:100%;margin-right: -15px;margin-left: -15px;}.col-md-12{width:100%;display:block;padding: 5px 15px;}.col-md-6{width: 50%;float:left;padding: 5px 15px;}table{width:100%;margin-top:30px;}th{text-aligh:left}td{padding:10px}table,th,td{border: 1px solid black; border-collapse: collapse;}</style><style>@media print {.modal-dialog { max-width: 1000px;} }</style></head>');
        a.document.write('<body >');
        a.document.write(divContents);
        a.document.write('</body></html>');
        a.document.close();
        setTimeout(function(){a.close();},10);
        a.print();
    });

    $('#return-table').DataTable( {
        "order": [],
        'language': {
            'lengthMenu': '_MENU_ records per page',
             "info":      '<small>Showing _START_ - _END_ (_TOTAL_)</small>',
            "search":  'Search',
            'paginate': {
                    'previous': '<i class="dripicons-chevron-left"></i>',
                    'next': '<i class="dripicons-chevron-right"></i>'
            }
        },
        'columnDefs': [
            {
                "orderable": false,
                'targets': [0, 7]
            },
            {
                'render': function(data, type, row, meta){
                    if(type === 'display'){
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
        'select': { style: 'multi',  selector: 'td:first-child'},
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
                action: function(e, dt, button, config) {
                    datatable_sum(dt, true);
                    $.fn.dataTable.ext.buttons.pdfHtml5.action.call(this, e, dt, button, config);
                    datatable_sum(dt, false);
                },
                footer:true
            },
            {
                extend: 'csv',
                text: '<i title="export to csv" class="fa fa-file-text-o"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible'
                },
                action: function(e, dt, button, config) {
                    datatable_sum(dt, true);
                    $.fn.dataTable.ext.buttons.csvHtml5.action.call(this, e, dt, button, config);
                    datatable_sum(dt, false);
                },
                footer:true
            },
            {
                extend: 'print',
                text: '<i title="print" class="fa fa-print"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible'
                },
                action: function(e, dt, button, config) {
                    datatable_sum(dt, true);
                    $.fn.dataTable.ext.buttons.print.action.call(this, e, dt, button, config);
                    datatable_sum(dt, false);
                },
                footer:true
            },
            {
                text: '<i title="delete" class="dripicons-cross"></i>',
                className: 'buttons-delete',
                action: function ( e, dt, node, config ) {
                    if(user_verified == '1') {
                        return_id.length = 0;
                        $(':checkbox:checked').each(function(i){
                            if(i){
                                var returns = $(this).closest('tr').data('return');
                                return_id[i-1] = returns[11];
                            }
                        });
                        if(return_id.length && confirm("Are you sure want to delete?")) {
                            $.ajax({
                                type:'POST',
                                url:'return-purchase/deletebyselection',
                                data:{
                                    returnIdArray: return_id
                                },
                                success:function(data){
                                    alert(data);
                                    dt.rows({ page: 'current', selected: true }).remove().draw(false);
                                }
                            });
                            //dt.rows({ page: 'current', selected: true }).remove().draw(false);
                        }
                        else if(!return_id.length)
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
    } );


    function datatable_sum(dt_selector, is_calling_first) {
        if (dt_selector.rows( '.selected' ).any() && is_calling_first) {
            var rows = dt_selector.rows( '.selected' ).indexes();
            $( dt_selector.column( 6 ).footer() ).html('₹ ' + dt_selector.cells( rows, 6, { page: 'current' } ).data().sum().toFixed(2));
        }
        else {
            $( dt_selector.column( 6 ).footer() ).html('₹ ' + dt_selector.column( 6, {page:'current'} ).data().sum().toFixed(2));
        }
    }

    function returnDetails(returns){
        $('input[name="return_id"]').val(returns[11]);
        
        var htmltext = `
            <div class="row mb-4">
                <div class="col-md-6">
                    <div class="p-3 rounded-lg bg-light border-left border-indigo" style="border-left-width: 4px !important;">
                        <p class="text-uppercase small font-weight-bold text-muted mb-1">Return Information</p>
                        <h5 class="font-weight-bold mb-1">${returns[1]}</h5>
                        <p class="mb-0 text-secondary"><i class="dripicons-calendar mr-1"></i> ${returns[0]}</p>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-md-6">
                    <div class="mb-3">
                        <p class="text-uppercase small font-weight-bold text-indigo mb-2">From (Warehouse)</p>
                        <h6 class="font-weight-bold mb-1">${returns[2]}</h6>
                        <p class="text-muted small mb-0"><i class="dripicons-phone mr-1"></i> ${returns[3]}</p>
                        <p class="text-muted small mb-0"><i class="dripicons-location mr-1"></i> ${returns[4]}</p>
                    </div>
                </div>
                <div class="col-md-6 text-md-right">
                    <div class="mb-3">
                        <p class="text-uppercase small font-weight-bold text-indigo mb-2">To (Supplier)</p>
                        <h6 class="font-weight-bold mb-1">${returns[5]}</h6>
                        <p class="text-muted small mb-0">${returns[6]}</p>
                        <p class="text-muted small mb-0">${returns[7]}</p>
                        <p class="text-muted small mb-0">${returns[8]}</p>
                        <p class="text-muted small mb-0">${returns[9]}, ${returns[10]}</p>
                    </div>
                </div>
            </div>`;

        $.get('return-purchase/product_return/' + returns[11], function(data){
            $(".product-return-list tbody").remove();
            var name_code = data[0];
            var qty = data[1];
            var unit_code = data[2];
            var tax = data[3];
            var tax_rate = data[4];
            var discount = data[5];
            var subtotal = data[6];
            var batch_no = data[7];
            var newBody = $("<tbody>");
            $.each(name_code, function(index){
                var newRow = $("<tr>");
                var cols = '';
                cols += '<td>' + (index+1) + '</td>';
                cols += '<td><span class="font-weight-bold text-dark">' + name_code[index] + '</span></td>';
                cols += '<td><span class="badge badge-light">' + (batch_no[index] || 'N/A') + '</span></td>';
                cols += '<td>' + qty[index] + ' ' + unit_code[index] + '</td>';
                cols += '<td>₹ ' + (subtotal[index] / qty[index]).toFixed(2) + '</td>';
                cols += '<td>₹ ' + tax[index] + ' <small class="text-muted">(' + tax_rate[index] + '%)</small></td>';
                cols += '<td>₹ ' + discount[index] + '</td>';
                cols += '<td class="text-right font-weight-bold text-dark">₹ ' + subtotal[index] + '</td>';
                newRow.append(cols);
                newBody.append(newRow);
            });

            // Summary Rows
            var summaryRows = '';
            summaryRows += `
                <tr class="bg-light border-top">
                    <td colspan="7" class="text-right font-weight-bold">Product Total:</td>
                    <td class="text-right font-weight-bold text-dark">₹ ${returns[14]}</td>
                </tr>
                <tr>
                    <td colspan="7" class="text-right font-weight-bold">Order Tax:</td>
                    <td class="text-right font-weight-bold text-dark">₹ ${returns[15]} <small class="text-muted">(${returns[16]}%)</small></td>
                </tr>
                <tr class="bg-indigo text-white shadow-sm" style="background: #4f46e5 !important; color: white !important;">
                    <td colspan="7" class="text-right font-weight-bold text-uppercase" style="font-size: 0.8rem; letter-spacing: 0.05em;">Grand Total:</td>
                    <td class="text-right font-weight-bold" style="font-size: 1.1rem;">₹ ${returns[17]}</td>
                </tr>`;
            
            newBody.append(summaryRows);
            $("table.product-return-list").append(newBody);
        });

        var htmlfooter = `
            <div class="row">
                <div class="col-md-6">
                    <div class="mb-3 p-3 rounded bg-light border">
                        <p class="text-uppercase small font-weight-bold text-muted mb-2">Notes</p>
                        <p class="mb-1 small"><strong>Return Note:</strong> ${returns[18] || 'N/A'}</p>
                        <p class="mb-0 small"><strong>Staff Note:</strong> ${returns[19] || 'N/A'}</p>
                    </div>
                </div>
                <div class="col-md-6 text-md-right">
                    <div class="p-3">
                        <p class="text-uppercase small font-weight-bold text-muted mb-1">Created By</p>
                        <p class="mb-0 font-weight-bold text-dark">${returns[20]}</p>
                        <p class="mb-0 text-muted small">${returns[21]}</p>
                    </div>
                </div>
            </div>`;

        $('#return-content').html(htmltext);
        $('#return-footer').html(htmlfooter);
        $('#return-details').modal('show');
    }

    if(all_permission.indexOf("purchase-return-delete") == -1)
        $('.buttons-delete').addClass('d-none');
</script>
@endpush
