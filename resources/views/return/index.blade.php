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
                    <h4><i class="dripicons-return mr-2 text-indigo"></i> Sale Returns</h4>
                    @if(in_array("returns-add", $all_permission))
                        <a href="{{route('return-sale.create')}}" class="btn btn-info shadow-sm">
                            <i class="dripicons-plus mr-2"></i> Record New Return
                        </a>
                    @endif
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table id="return-table" class="table table-hover mb-0 return-list">
                            <thead>
                                <tr>
                                    <th class="not-exported" width="40"></th>
                                    <th>Return Date</th>
                                    <th>Reference ID</th>
                                    <th>Origin (Biller)</th>
                                    <th>Customer Name</th>
                                    <th>Storage Location</th>
                                    <th class="text-right">Grand Total</th>
                                    <th class="not-exported text-right" width="120">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($lims_return_all as $key=>$return)
                                <tr class="return-link" data-return='["{{date($general_setting->date_format, strtotime($return->created_at->toDateString()))}}", "{{$return->reference_no}}", "{{$return->warehouse->name}}", "{{$return->biller->name}}", "{{$return->biller->company_name}}","{{$return->biller->email}}", "{{$return->biller->phone_number}}", "{{$return->biller->address}}", "{{$return->biller->city}}", "{{$return->customer->name}}", "{{$return->customer->phone_number}}", "{{$return->customer->address}}", "{{$return->customer->city}}", "{{$return->id}}", "{{$return->total_tax}}", "{{$return->total_discount}}", "{{$return->total_price}}", "{{$return->order_tax}}", "{{$return->order_tax_rate}}", "{{$return->grand_total}}", "{{$return->return_note}}", "{{$return->staff_note}}", "{{$return->user->name}}", "{{$return->user->email}}"]'>
                                    <td>{{$key}}</td>
                                    <td>
                                        <div class="font-weight-bold text-dark">{{ date($general_setting->date_format, strtotime($return->created_at->toDateString())) }}</div>
                                        <div class="text-muted small">{{ $return->created_at->toTimeString() }}</div>
                                    </td>
                                    <td><span class="reference-no">{{ $return->reference_no }}</span></td>
                                    <td><span class="font-weight-bold text-dark">{{ $return->biller->name }}</span></td>
                                    <td><span class="text-dark font-weight-bold">{{ $return->customer->name }}</span></td>
                                    <td><span class="text-dark">{{$return->warehouse->name}}</span></td>
                                    <td class="text-right grand-total">₹{{ number_format($return->grand_total, 0) }}</td>
                                    <td class="text-right">
                                        <div class="btn-group">
                                            <button type="button" class="btn btn-outline-primary btn-sm rounded-pill px-3 dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Options
                                            </button>
                                            <ul class="dropdown-menu edit-options dropdown-menu-right shadow-lg border-0" user="menu">
                                                <li>
                                                    <button type="button" class="view dropdown-item text-primary"><i class="fa fa-eye mr-2"></i> Quick View</button>
                                                </li>
                                                @if(in_array("returns-edit", $all_permission))
                                                <li>
                                                    <a href="{{ route('return-sale.edit', $return->id) }}" class="dropdown-item text-info"><i class="dripicons-document-edit mr-2"></i> Edit Record</a>
                                                </li>
                                                @endif
                                                <li class="divider my-1"></li>
                                                @if(in_array("returns-delete", $all_permission))
                                                {{ Form::open(['route' => ['return-sale.destroy', $return->id], 'method' => 'DELETE'] ) }}
                                                <li>
                                                    <button type="submit" class="dropdown-item text-danger w-100 text-left border-0 bg-transparent" onclick="return confirmDelete()"><i class="dripicons-trash mr-2"></i> Delete Record</button>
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

    <div id="return-details" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
        <div role="document" class="modal-dialog modal-lg">
          <div class="modal-content" style="border-radius: 24px; border: none; overflow: hidden;">
            <div class="modal-header" style="background: #f8fafc; border-bottom: 1px solid #f1f5f9; padding: 1.5rem 2rem;">
                <h5 id="exampleModalLabel" class="modal-title font-weight-bold" style="color: #1e293b;"><i class="dripicons-information mr-2 text-indigo"></i> Return Transaction Details</h5>
                <button type="button" data-dismiss="modal" aria-label="Close" class="close" style="font-size: 1.5rem;"><span aria-hidden="true"><i class="dripicons-cross"></i></span></button>
            </div>
            <div class="modal-body p-4">
                <div class="row mb-4">
                    <div class="col-md-12 d-print-none mb-3">
                        <button id="print-btn" type="button" class="btn btn-outline-primary btn-sm rounded-pill px-3 mr-2"><i class="dripicons-print mr-1"></i> Print</button>
                        {{ Form::open(['route' => 'return-sale.sendmail', 'method' => 'post', 'class' => 'sendmail-form d-inline'] ) }}
                            <input type="hidden" name="return_id">
                            <button class="btn btn-outline-indigo btn-sm rounded-pill px-3"><i class="dripicons-mail mr-1"></i> Email</button>
                        {{ Form::close() }}
                    </div>
                </div>
                
                <div id="return-content" class="mb-4">
                </div>
                
                <div class="table-responsive">
                    <table class="table order-list product-return-list">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Product</th>
                                <th>Batch No</th>
                                <th>Qty</th>
                                <th>Unit Price</th>
                                <th>Tax</th>
                                <th>Discount</th>
                                <th>Subtotal</th>
                            </tr>
                        </thead>
                        <tbody>
                        </tbody>
                    </table>
                </div>
                <div id="return-footer" class="mt-4 p-3 bg-light rounded-lg" style="border-radius: 16px;"></div>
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
    $("ul#return #sale-return-menu").addClass("active");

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
        var returns = $(this).closest('tr').data('return');
        returnDetails(returns);
    });

    $("#print-btn").on("click", function(){
        var divContents = document.getElementById("return-details").innerHTML;
        var a = window.open('');
        a.document.write('<html>');
        a.document.write('<head><style>body{font-family: "Inter", sans-serif;line-height: 1.5; color: #1e293b;}.d-print-none{display:none}.text-center{text-align:center}.row{display: flex; flex-wrap: wrap; margin-right: -15px;margin-left: -15px;}.col-md-12{width:100%;padding: 5px 15px;}.col-md-6{width: 50%;padding: 5px 15px;}table{width:100%;margin-top:30px; border-collapse: collapse;}th{text-align:left; background: #f8fafc; color: #64748b; font-weight: 700; text-transform: uppercase; font-size: 0.75rem; padding: 12px;}td{padding:12px; border-bottom: 1px solid #f1f5f9; font-size: 0.9rem;} .font-weight-bold{font-weight: 700;}</style></head>');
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
                                return_id[i-1] = returns[13];
                            }
                        });
                        if(return_id.length && confirm("Are you sure want to delete?")) {
                            $.ajax({
                                type:'POST',
                                url:'return-sale/deletebyselection',
                                data:{
                                    returnIdArray: return_id
                                },
                                success:function(data){
                                    alert(data);
                                    dt.rows({ page: 'current', selected: true }).remove().draw(false);
                                }
                            });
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
        var rows = dt_selector.rows( { page: 'current' } ).indexes();
        if (dt_selector.rows( '.selected' ).any() && is_calling_first) {
            rows = dt_selector.rows( '.selected' ).indexes();
        }

        $( dt_selector.column( 6 ).footer() ).html(dt_selector.cells( rows, 6, { page: 'current' } ).data().sum().toFixed(0));
    }

    function returnDetails(returns){
        $('input[name="return_id"]').val(returns[13]);
        var htmltext = '<div class="row"><div class="col-md-12 mb-3"><div class="reference-no" style="font-size: 1.5rem;">'+returns[1]+'</div><div class="text-muted">'+returns[0]+'</div></div><div class="col-md-6"><strong>Storage Location:</strong><br><span class="text-indigo font-weight-bold">'+returns[2]+'</span><br><br><strong>From:</strong><br><div class="text-dark">'+returns[3]+'<br>'+returns[4]+'<br>'+returns[5]+'<br>'+returns[6]+'<br>'+returns[7]+'<br>'+returns[8]+'</div></div><div class="col-md-6"><strong>To:</strong><br><div class="text-dark">'+returns[9]+'<br>'+returns[10]+'<br>'+returns[11]+'<br>'+returns[12]+'</div></div></div>';
        $.get('return-sale/product_return/' + returns[13], function(data){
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
                cols += '<td>' + name_code[index] + '</td>';
                cols += '<td>' + (batch_no[index] ? batch_no[index] : 'N/A') + '</td>';
                cols += '<td>' + qty[index] + ' ' + unit_code[index] + '</td>';
                cols += '<td>₹' + (subtotal[index] / qty[index]).toFixed(0) + '</td>';
                cols += '<td>₹' + tax[index].toFixed(0) + ' (' + tax_rate[index] + '%)' + '</td>';
                cols += '<td>₹' + discount[index].toFixed(0) + '</td>';
                cols += '<td class="font-weight-bold text-dark">₹' + subtotal[index].toFixed(0) + '</td>';
                newRow.append(cols);
                newBody.append(newRow);
            });

            var newRow = $("<tr>");
            cols = '';
            cols += '<td colspan=7 class="text-right"><strong>Subtotal:</strong></td>';
            cols += '<td class="font-weight-bold">₹' + returns[16] + '</td>';
            newRow.append(cols);
            newBody.append(newRow);

            var newRow = $("<tr>");
            cols = '';
            cols += '<td colspan=7 class="text-right"><strong>Order Tax:</strong></td>';
            cols += '<td class="font-weight-bold">₹' + returns[17] + ' (' + returns[18] + '%)' + '</td>';
            newRow.append(cols);
            newBody.append(newRow);

            var newRow = $("<tr>");
            cols = '';
            cols += '<td colspan=7 class="text-right"><strong class="text-indigo" style="font-size: 1.2rem;">Grand Total:</strong></td>';
            cols += '<td><strong class="text-indigo" style="font-size: 1.2rem;">₹' + returns[19] + '</strong></td>';
            newRow.append(cols);
            newBody.append(newRow);

            $("table.product-return-list").append(newBody);
        });
        var htmlfooter = '<div class="row"><div class="col-md-6"><p class="mb-1 text-muted small uppercase font-weight-bold">Return Note</p><p class="text-dark">'+(returns[20] ? returns[20] : 'None')+'</p></div><div class="col-md-6"><p class="mb-1 text-muted small uppercase font-weight-bold">Staff Note</p><p class="text-dark">'+(returns[21] ? returns[21] : 'None')+'</p></div><div class="col-md-12 mt-3 pt-3 border-top"><p class="mb-0 text-muted small">Processed by <strong>'+returns[22]+'</strong> ('+returns[23]+')</p></div></div>';
        $('#return-content').html(htmltext);
        $('#return-footer').html(htmlfooter);
        $('#return-details').modal('show');
    }

    if(all_permission.indexOf("returns-delete") == -1)
        $('.buttons-delete').addClass('d-none');
</script>
@endpush
