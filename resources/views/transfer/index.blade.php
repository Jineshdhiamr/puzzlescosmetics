@extends('layout.main') @section('content')
@if(session()->has('message'))
  <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('message') }}</div>
@endif
@if(session()->has('not_permitted'))
  <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
@endif


<style>
    .card {
        border-radius: 24px;
        border: none;
        box-shadow: 0 10px 40px rgba(0,0,0,0.04);
        margin-top: 1.5rem;
    }
    .card-header {
        background: transparent;
        border-bottom: 1px solid #f1f5f9;
        padding: 2rem;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    .card-header h4 {
        margin: 0;
        font-weight: 800;
        color: #1e293b;
        letter-spacing: -0.025em;
        font-size: 1.5rem;
    }

    .btn-info {
        background: #4f46e5;
        border: none;
        padding: 0.75rem 1.5rem;
        font-weight: 700;
        border-radius: 12px;
        box-shadow: 0 10px 15px -3px rgba(79, 70, 229, 0.3);
        transition: all 0.3s;
        color: white;
    }
    .btn-info:hover {
        background: #4338ca;
        transform: translateY(-2px);
        box-shadow: 0 20px 25px -5px rgba(79, 70, 229, 0.4);
        color: white;
    }

    .btn-primary {
        background: #fff;
        border: 2px solid #e2e8f0;
        padding: 0.75rem 1.5rem;
        font-weight: 700;
        border-radius: 12px;
        transition: all 0.3s;
        color: #475569;
    }
    .btn-primary:hover {
        background: #f8fafc;
        border-color: #cbd5e1;
        color: #1e293b;
    }

    .table thead th {
        background: #f8fafc;
        color: #64748b;
        font-weight: 700;
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 0.05em;
        border: none;
        padding: 1.25rem 1rem;
    }
    .table tbody td {
        padding: 1.5rem 1rem;
        vertical-align: middle;
        border-bottom: 1px solid #f1f5f9;
        color: #1e293b;
        font-size: 0.95rem;
    }

    .badge-soft {
        padding: 0.5rem 1rem;
        border-radius: 10px;
        font-weight: 700;
        font-size: 0.8rem;
    }
    .badge-soft-success { background: #ecfdf5; color: #059669; border: 1px solid #d1fae5; }
    .badge-soft-warning { background: #fffbeb; color: #d97706; border: 1px solid #fef3c7; }
    .badge-soft-danger { background: #fef2f2; color: #dc2626; border: 1px solid #fee2e2; }

    .reference-no {
        color: #4338ca;
        font-weight: 800;
        letter-spacing: -0.01em;
    }
    .grand-total {
        font-weight: 800;
        color: #1e293b;
        font-size: 1.1rem;
    }

    .dropdown-menu {
        border-radius: 16px;
        padding: 0.5rem;
        border: 1px solid #f1f5f9;
        box-shadow: 0 20px 25px -5px rgba(0,0,0,0.1);
    }
    .dropdown-item {
        border-radius: 10px;
        padding: 0.6rem 1rem;
        font-weight: 600;
        color: #475569;
        transition: all 0.2s;
    }
    .dropdown-item:hover {
        background: #f8fafc;
        color: #4f46e5;
    }
</style>

<div class="side-navbar-wrapper">
    <section>
        <div class="container-fluid">
            <div class="card mt-4">
                <div class="card-header">
                    <h4><i class="dripicons-export mr-2 text-indigo"></i> Inventory Transfers</h4>
                    <div class="header-actions">
                        @if(in_array("transfers-add", $all_permission))
                            <a href="{{route('transfers.create')}}" class="btn btn-info mr-2 shadow-sm">
                                <i class="dripicons-plus mr-2"></i> Create Transfer
                            </a>
                            <a href="{{url('transfers/transfer_by_csv')}}" class="btn btn-primary shadow-sm">
                                <i class="dripicons-copy mr-2"></i> Import CSV
                            </a>
                        @endif
                    </div>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table id="transfer-table" class="table table-hover mb-0 transfer-list">
                            <thead>
                                <tr>
                                    <th class="not-exported" width="40"></th>
                                    <th>Transfer Date</th>
                                    <th>Reference No</th>
                                    <th>From (Warehouse)</th>
                                    <th>To (Warehouse)</th>
                                    <th>Product Cost</th>
                                    <th>Product Tax</th>
                                    <th class="text-right">Grand Total</th>
                                    <th>Status</th>
                                    <th class="not-exported text-right" width="120">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($lims_transfer_all as $key=>$transfer)
                                <?php
                                    if($transfer->status == 1) {
                                        $status = 'Completed';
                                        $status_class = 'badge-soft-success';
                                    } elseif($transfer->status == 2) {
                                        $status = 'Pending';
                                        $status_class = 'badge-soft-danger';
                                    } elseif($transfer->status == 3) {
                                        $status = 'Sent';
                                        $status_class = 'badge-soft-warning';
                                    }
                                ?>
                                <tr class="transfer-link" data-transfer='["{{date($general_setting->date_format, strtotime($transfer->created_at->toDateString()))}}", "{{$transfer->reference_no}}", "{{$status}}", "{{$transfer->id}}", "{{$transfer->fromWarehouse->name}}", "{{$transfer->fromWarehouse->phone}}", "{{preg_replace("/\s+/S", " ", $transfer->fromWarehouse->address)}}", "{{$transfer->toWarehouse->name}}", "{{$transfer->toWarehouse->phone}}", "{{preg_replace("/\s+/S", " ", $transfer->toWarehouse->address)}}", "{{$transfer->total_tax}}", "{{$transfer->total_cost}}", "{{$transfer->shipping_cost}}", "{{$transfer->grand_total}}", "{{$transfer->note}}", "{{$transfer->user->name}}", "{{$transfer->user->email}}"]'>
                                    <td>{{$key}}</td>
                                    <td>
                                        <div class="font-weight-bold text-dark">{{ date($general_setting->date_format, strtotime($transfer->created_at->toDateString())) }}</div>
                                        <div class="text-muted small">{{ $transfer->created_at->toTimeString() }}</div>
                                    </td>
                                    <td><span class="reference-no">{{ $transfer->reference_no }}</span></td>
                                    <td><span class="font-weight-bold text-dark">{{ $transfer->fromWarehouse->name }}</span></td>
                                    <td><span class="text-dark font-weight-bold">{{ $transfer->toWarehouse->name }}</span></td>
                                    <td>₹{{ number_format($transfer->total_cost, 0) }}</td>
                                    <td>₹{{ number_format($transfer->total_tax, 0) }}</td>
                                    <td class="text-right grand-total">₹{{ number_format($transfer->grand_total, 0) }}</td>
                                    <td><span class="badge-soft {{ $status_class }}">{{$status}}</span></td>
                                    <td class="text-right">
                                        <div class="btn-group">
                                            <button type="button" class="btn btn-outline-primary btn-sm rounded-pill px-3 dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Options
                                            </button>
                                            <ul class="dropdown-menu edit-options dropdown-menu-right shadow-lg border-0" user="menu">
                                                <li>
                                                    <button type="button" class="view dropdown-item text-primary"><i class="fa fa-eye mr-2"></i> Quick View</button>
                                                </li>
                                                @if(in_array("transfers-edit", $all_permission))
                                                <li>
                                                    <a href="{{ route('transfers.edit', $transfer->id) }}" class="dropdown-item text-info"><i class="dripicons-document-edit mr-2"></i> Edit Transfer</a>
                                                </li>
                                                @endif
                                                <li class="divider my-1"></li>
                                                @if(in_array("transfers-delete", $all_permission))
                                                {{ Form::open(['route' => ['transfers.destroy', $transfer->id], 'method' => 'DELETE'] ) }}
                                                <li>
                                                    <button type="submit" class="dropdown-item text-danger w-100 text-left border-0 bg-transparent" onclick="return confirmDelete()"><i class="dripicons-trash mr-2"></i> Delete Transfer</button>
                                                </li>
                                                {{ Form::close() }}
                                                @endif
                                            </ul>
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
    </section>
</div>

<div id="transfer-details" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
    <div role="document" class="modal-dialog">
      <div class="modal-content">
        <div class="container mt-3 pb-2 border-bottom">
            <div class="row">
                <div class="col-md-6 d-print-none">
                    <button id="print-btn" type="button" class="btn btn-default btn-sm"><i class="dripicons-print"></i> Print</button>
                </div>
                <div class="col-md-6 d-print-none text-right">
                    <button type="button" id="close-btn" data-dismiss="modal" aria-label="Close" class="close"><span aria-hidden="true"><i class="dripicons-cross"></i></span></button>
                </div>
                <div class="col-md-12 text-center mt-3">
                    <h3 id="exampleModalLabel" class="modal-title font-weight-bold">{{$general_setting->site_title}}</h3>
                    <p class="text-muted">Transfer Details</p>
                </div>
            </div>
        </div>
        <div id="transfer-content" class="modal-body"></div>
        <div class="px-4">
            <table class="table table-bordered product-transfer-list">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Product</th>
                        <th>Batch No</th>
                        <th>Qty</th>
                        <th>Unit Cost</th>
                        <th>Tax</th>
                        <th>Subtotal</th>
                    </tr>
                </thead>
                <tbody>
                </tbody>
            </table>
        </div>
        <div id="transfer-footer" class="modal-body"></div>
      </div>
    </div>
</div>


@endsection

@push('scripts')
<script type="text/javascript">
    $("ul#transfer").siblings('a').attr('aria-expanded','true');
    $("ul#transfer").addClass("show");
    $("ul#transfer #transfer-list-menu").addClass("active");

    var all_permission = <?php echo json_encode($all_permission) ?>;
    var transfer_id = [];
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

    $("tr.transfer-link td:not(:first-child, :last-child)").on("click", function(){
        var transfer = $(this).parent().data('transfer');
        transferDetails(transfer);
    });

    $(".view").on("click", function(){
        var transfer = $(this).parent().parent().parent().parent().parent().data('transfer');
        transferDetails(transfer);
    });

    $("#print-btn").on("click", function(){
        var divContents = document.getElementById("transfer-details").innerHTML;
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

    $('#transfer-table').DataTable( {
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
                'targets': [0, 9]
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
                        transfer_id.length = 0;
                        $(':checkbox:checked').each(function(i){
                            if(i){
                                var transfer = $(this).closest('tr').data('transfer');
                                transfer_id[i-1] = transfer[3];
                            }
                        });
                        if(transfer_id.length && confirm("Are you sure want to delete?")) {
                            $.ajax({
                                type:'POST',
                                url:'transfers/deletebyselection',
                                data:{
                                    transferIdArray: transfer_id
                                },
                                success:function(data){
                                    alert(data);
                                }
                            });
                            dt.rows({ page: 'current', selected: true }).remove().draw(false);
                        }
                        else if(!transfer_id.length)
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

            $( dt_selector.column( 5 ).footer() ).html(dt_selector.cells( rows, 5, { page: 'current' } ).data().sum().toFixed(2));
            $( dt_selector.column( 6 ).footer() ).html(dt_selector.cells( rows, 6, { page: 'current' } ).data().sum().toFixed(2));
            $( dt_selector.column( 7 ).footer() ).html(dt_selector.cells( rows, 7, { page: 'current' } ).data().sum().toFixed(2));
        }
        else {
            $( dt_selector.column( 5 ).footer() ).html(dt_selector.cells( rows, 5, { page: 'current' } ).data().sum().toFixed(2));
            $( dt_selector.column( 6 ).footer() ).html(dt_selector.cells( rows, 6, { page: 'current' } ).data().sum().toFixed(2));
            $( dt_selector.column( 7 ).footer() ).html(dt_selector.cells( rows, 7, { page: 'current' } ).data().sum().toFixed(2));
        }
    }

    function transferDetails(transfer) {
        var htmltext = '<strong>Date: </strong>'+transfer[0]+'<br><strong>reference: </strong>'+transfer[1]+'<br><strong> Transfer Status: </strong>'+transfer[2]+'<br><br><div class="row"><div class="col-md-6"><strong>From:</strong><br>'+transfer[4]+'<br>'+transfer[5]+'<br>'+transfer[6]+'</div><div class="col-md-6"><div class="float-right"><strong>To:</strong><br>'+transfer[7]+'<br>'+transfer[8]+'<br>'+transfer[9]+'</div></div></div>';

        $.get('transfers/product_transfer/' + transfer[3], function(data) {
            $(".product-transfer-list tbody").remove();
            var name_code = data[0];
            var qty = data[1];
            var unit_code = data[2];
            var tax = data[3];
            var tax_rate = data[4];
            var subtotal = data[5];
            var batch_no = data[6];
            var newBody = $("<tbody>");
            $.each(name_code, function(index) {
                var newRow = $("<tr>");
                var cols = '';
                cols += '<td><strong>' + (index+1) + '</strong></td>';
                cols += '<td>' + name_code[index] + '</td>';
                cols += '<td>' + batch_no[index] + '</td>';
                cols += '<td>' + qty[index] + ' ' + unit_code[index] + '</td>';
                cols += '<td>' + (subtotal[index] / qty[index]) + '</td>';
                cols += '<td>' + tax[index] + '(' + tax_rate[index] + '%)' + '</td>';
                cols += '<td>' + subtotal[index] + '</td>';
                newRow.append(cols);
                newBody.append(newRow);
            });

            var newRow = $("<tr>");
            cols = '';
            cols += '<td colspan=5><strong>Total:</strong></td>';
            cols += '<td>' + transfer[10] + '</td>';
            cols += '<td>' + transfer[11] + '</td>';
            newRow.append(cols);
            newBody.append(newRow);

            var newRow = $("<tr>");
            cols = '';
            cols += '<td colspan=6><strong>Shipping Cost:</strong></td>';
            cols += '<td>' + transfer[12] + '</td>';
            newRow.append(cols);
            newBody.append(newRow);

            var newRow = $("<tr>");
            cols = '';
            cols += '<td colspan=6><strong>grand total:</strong></td>';
            cols += '<td>' + transfer[13] + '</td>';
            newRow.append(cols);
            newBody.append(newRow);

             $("table.product-transfer-list").append(newBody);
        });

        var htmlfooter = '<p><strong>Note:</strong> '+transfer[14]+'</p><strong>Created By:</strong><br>'+transfer[15]+'<br>'+transfer[16];

        $('#transfer-content').html(htmltext);
        $('#transfer-footer').html(htmlfooter);
        $('#transfer-details').modal('show');
    }

    if(all_permission.indexOf("transfers-delete") == -1)
        $('.buttons-delete').addClass('d-none');
</script>
@endpush
