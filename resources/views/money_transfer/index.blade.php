@extends('layout.main') @section('content')
@if(session()->has('message'))
  <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('message') }}</div>
@endif
@if(session()->has('not_permitted'))
  <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
@endif


<style>
    /* Premium At-The-Atelier Design Tokens */
    .card {
        border-radius: 24px;
        border: none;
        box-shadow: 0 10px 40px rgba(0,0,0,0.04);
        overflow: hidden;
    }
    .card-header {
        background: #ffffff;
        border-bottom: 1px solid #f1f5f9;
        padding: 1.5rem 2rem;
    }
    .card-header h4 {
        margin: 0;
        font-weight: 800;
        color: #1e293b;
        letter-spacing: -0.025em;
    }
    .btn-info {
        background: #4f46e5 !important;
        border: none;
        border-radius: 12px;
        padding: 0.75rem 1.5rem;
        font-weight: 600;
        box-shadow: 0 4px 6px -1px rgba(79, 70, 229, 0.2);
        transition: all 0.2s ease;
    }
    .btn-info:hover {
        background: #4338ca !important;
        transform: translateY(-2px);
        box-shadow: 0 10px 15px -3px rgba(79, 70, 229, 0.3);
    }
    
    /* Table Modernization */
    .table-modern {
        margin-bottom: 0;
    }
    .table-modern thead th {
        background: #f8fafc;
        color: #64748b;
        font-weight: 700;
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 0.05em;
        border-bottom: 2px solid #e2e8f0;
        padding: 1rem;
    }
    .table-modern tbody td {
        padding: 1rem;
        vertical-align: middle;
        border-bottom: 1px solid #f1f5f9;
        color: #334155;
    }
    .table-modern tbody tr:hover {
        background-color: #f8fafc;
    }
    
    /* Action Dropdown Styling */
    .btn-group .btn-default {
        background: #f1f5f9;
        border: none;
        color: #475569;
        border-radius: 8px;
        padding: 0.5rem 1rem;
        font-weight: 600;
        transition: all 0.2s;
    }
    .btn-group .btn-default:hover {
        background: #e2e8f0;
        color: #1e293b;
    }
    .dropdown-menu {
        border: none;
        border-radius: 16px;
        box-shadow: 0 10px 40px rgba(0,0,0,0.1);
        padding: 0.5rem;
    }
    .dropdown-menu li button {
        border-radius: 8px;
        padding: 0.5rem 1rem;
        width: 100%;
        text-align: left;
        transition: all 0.2s;
    }
    .dropdown-menu li button:hover {
        background: #f8fafc;
        color: #4f46e5;
    }

    /* Modal Styling */
    .modal-content {
        border-radius: 24px;
        border: none;
        box-shadow: 0 25px 50px -12px rgba(0,0,0,0.25);
    }
    .modal-header {
        border-bottom: 1px solid #f1f5f9;
        padding: 1.5rem 2rem;
        border-radius: 24px 24px 0 0;
    }
    .modal-title {
        font-weight: 800;
        color: #1e293b;
    }
    .modal-body {
        padding: 2rem;
    }
    .form-group label {
        font-weight: 700;
        color: #475569;
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 0.05em;
        margin-bottom: 0.5rem;
    }
    .form-control {
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        padding: 0.75rem 1rem;
        font-weight: 500;
        transition: all 0.2s;
    }
    .form-control:focus {
        border-color: #4f46e5;
        box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.1);
    }
</style>

<section>
    <div class="container-fluid mb-4">
        <div class="d-flex justify-content-between align-items-center">
            <h2 class="font-weight-bold text-dark mb-0">Money Transfers</h2>
            <button class="btn btn-info" data-toggle="modal" data-target="#create-money-transfer-modal">
                <i class="dripicons-plus mr-1"></i> Add Money Transfer
            </button>
        </div>
    </div>
    <div class="container-fluid">
        <div class="card">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table id="money-transfer-table" class="table table-modern">
                        <thead>
                            <tr>
                                <th class="not-exported" style="width: 5%"></th>
                                <th>Date</th>
                                <th>Reference No</th>
                                <th>From Account</th>
                                <th>To Account</th>
                                <th>Amount</th>
                                <th>Remark</th>
                                <th class="not-exported text-right" style="width: 10%">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach($lims_money_transfer_all as $key=>$money_transfer)
                            <tr data-id="{{$money_transfer->id}}">
                                <td>{{$key}}</td>
                                <td>{{date($general_setting->date_format, strtotime($money_transfer->transfer_date)) }}</td>
                                <td><span class="font-weight-bold text-dark">{{ $money_transfer->reference_no }}</span></td>
                                <td>{{ $money_transfer->fromAccount->name }}</td>
                                <td>{{ $money_transfer->toAccount->name }}</td>
                                <td class="font-weight-bold">₹ {{ number_format((float)$money_transfer->amount, 2, '.', '') }}</td>
                                <td><span class="text-muted small">{{ $money_transfer->remark }}</span></td>
                                <td class="text-right">
                                    <div class="btn-group">
                                        <button type="button" class="btn btn-default btn-sm dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                            Action <span class="caret"></span>
                                        </button>
                                        <ul class="dropdown-menu edit-options dropdown-menu-right">
                                            <li><button type="button" id="edit-btn" data-id="{{$money_transfer->id}}" data-from_id="{{$money_transfer->from_account_id}}" data-to_id="{{$money_transfer->to_account_id}}" data-amount="{{$money_transfer->amount}}" data-date="{{date('d-m-Y', strtotime($money_transfer->transfer_date))}}" data-remark="{{$money_transfer->remark}}" class="edit-btn btn btn-link" data-toggle="modal" data-target="#edit-money-transfer-modal">
                                                <i class="dripicons-document-edit text-primary mr-2"></i> Edit
                                            </button></li>
                                            <li class="divider border-bottom my-1"></li>
                                            {{ Form::open(['route' => ['money-transfers.destroy', $money_transfer->id], 'method' => 'DELETE'] ) }}
                                            <li>
                                                <button type="submit" class="btn btn-link text-danger" onclick="return confirmDelete()">
                                                    <i class="dripicons-trash mr-2"></i> Delete
                                                </button>
                                            </li>
                                            {{ Form::close() }}
                                        </ul>
                                    </div>
                                </td>
                            </tr>
                            @endforeach
                        </tbody>
                        <tfoot class="tfoot active bg-light">
                            <tr>
                                <th></th>
                                <th>Total</th>
                                <th></th>
                                <th></th>
                                <th></th>
                                <th></th>
                                <th></th>
                                <th></th>
                            </tr>
                        </tfoot>
                    </table>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Create Money Transfer modal -->
<div id="create-money-transfer-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
    <div role="document" class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 id="exampleModalLabel" class="modal-title"><i class="dripicons-plus text-indigo mr-2"></i>Add Money Transfer</h5>
                <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span aria-hidden="true"><i class="dripicons-cross"></i></span></button>
            </div>
            <div class="modal-body">
              <p class="text-muted mb-4"><small><i class="fa fa-info-circle mr-1"></i> The field labels marked with * are required input fields.</small></p>
                {!! Form::open(['route' => 'money-transfers.store', 'method' => 'post']) !!}
                  <div class="row">
                      <div class="col-md-6 form-group">
                          <label>From Account *</label>
                          <select class="form-control selectpicker" name="from_account_id" data-live-search="true" data-live-search-style="contains" title="Select from account..." required>
                          @foreach($lims_account_list as $account)
                              <option value="{{$account->id}}">{{$account->name}} [{{$account->account_no}}]</option>
                          @endforeach
                          </select>
                      </div>
                      <div class="col-md-6 form-group">
                          <label>To Account *</label>
                          <select class="form-control selectpicker" name="to_account_id" data-live-search="true" data-live-search-style="contains" title="Select to account..." required>
                          @foreach($lims_account_list as $account)
                              <option value="{{$account->id}}">{{$account->name}} [{{$account->account_no}}]</option>
                          @endforeach
                          </select>
                      </div>

                      <div class="col-md-6 form-group">
                          <label>Amount *</label>
                          <input type="number" name="amount" class="form-control" step="any" required>
                      </div>
                      <div class="col-md-6 form-group">
                          <label>Date *</label>
                          <input type="text" name="transfer_date" class="form-control date" value="{{date('d-m-Y')}}" required>
                      </div>
                      <div class="col-md-12 form-group mb-4">
                          <label>Remark</label>
                          <textarea name="remark" rows="3" class="form-control"></textarea>
                      </div>
                  </div>
                  <div class="form-group text-right mb-0">
                      <button type="button" class="btn btn-light mr-2" data-dismiss="modal">Cancel</button>
                      <button type="submit" class="btn btn-info">Submit</button>
                  </div>
                {{ Form::close() }}
            </div>
        </div>
    </div>
</div>

<!-- Edit Money Transfer modal -->
<div id="edit-money-transfer-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
    <div role="document" class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 id="exampleModalLabel" class="modal-title"><i class="dripicons-document-edit text-indigo mr-2"></i>Update Money Transfer</h5>
                <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span aria-hidden="true"><i class="dripicons-cross"></i></span></button>
            </div>
            <div class="modal-body">
                <p class="text-muted mb-4"><small><i class="fa fa-info-circle mr-1"></i> The field labels marked with * are required input fields.</small></p>
                {!! Form::open(['route' => ['money-transfers.update', 1], 'method' => 'put']) !!}
                  <div class="row">
                        <input type="hidden" name="id">
                      <div class="col-md-6 form-group">
                          <label>From Account *</label>
                          <select class="form-control selectpicker" name="from_account_id" data-live-search="true" data-live-search-style="contains" title="Select from account..." required>
                          @foreach($lims_account_list as $account)
                              <option value="{{$account->id}}">{{$account->name}} [{{$account->account_no}}]</option>
                          @endforeach
                          </select>
                      </div>
                      <div class="col-md-6 form-group">
                          <label>To Account *</label>
                          <select class="form-control selectpicker" name="to_account_id" data-live-search="true" data-live-search-style="contains" title="Select to account..." required>
                          @foreach($lims_account_list as $account)
                              <option value="{{$account->id}}">{{$account->name}} [{{$account->account_no}}]</option>
                          @endforeach
                          </select>
                      </div>

                      <div class="col-md-6 form-group">
                          <label>Amount *</label>
                          <input type="number" name="amount" class="form-control" step="any" required>
                      </div>
                      <div class="col-md-6 form-group">
                          <label>Date *</label>
                          <input type="text" name="transfer_date" class="form-control date" required>
                      </div>
                      <div class="col-md-12 form-group mb-4">
                          <label>Remark</label>
                          <textarea name="remark" rows="3" class="form-control"></textarea>
                      </div>
                  </div>
                  <div class="form-group text-right mb-0">
                      <button type="button" class="btn btn-light mr-2" data-dismiss="modal">Cancel</button>
                      <button type="submit" class="btn btn-info">Update Transfer</button>
                  </div>
                {{ Form::close() }}
            </div>
        </div>
    </div>
</div>




@endsection

@push('scripts')
<script type="text/javascript">

    $("ul#account").siblings('a').attr('aria-expanded','true');
    $("ul#account").addClass("show");
    $("ul#account #money-transfer-menu").addClass("active");

    var money_transfer_id = [];
    var user_verified = <?php echo json_encode(env('USER_VERIFIED')) ?>;


    $.ajaxSetup({
        headers: {
            'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
        }
    });

    $(document).ready(function() {
        $('#edit-btn').on('click', function() {
            $("#edit-money-transfer-modal select[name='from_account_id']").val($(this).data('from_id'));
            $("#edit-money-transfer-modal select[name='to_account_id']").val($(this).data('to_id'));
            $("#edit-money-transfer-modal input[name='id']").val($(this).data('id'));
            $("#edit-money-transfer-modal input[name='amount']").val($(this).data('amount'));
            $("#edit-money-transfer-modal input[name='transfer_date']").val($(this).data('date'));
            $("#edit-money-transfer-modal textarea[name='remark']").val($(this).data('remark'));
            $('.selectpicker').selectpicker('refresh');
        });

        $('.date').datepicker({
            format: "dd-mm-yyyy",
            autoclose: true,
            todayHighlight: true
        });
    })

    function confirmDelete() {
        if (confirm("Are you sure want to delete?")) {
            return true;
        }
        return false;
    }

    $('#money-transfer-table').DataTable( {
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
                        money_transfer_id.length = 0;
                        $(':checkbox:checked').each(function(i){
                            if(i){
                                money_transfer_id[i-1] = $(this).closest('tr').data('id');
                            }
                        });
                        if(money_transfer_id.length && confirm("Are you sure want to delete?")) {
                            $.ajax({
                                type:'POST',
                                url:'money_transfers/deletebyselection',
                                data:{
                                    money_transferIdArray: money_transfer_id
                                },
                                success:function(data){
                                    alert(data);
                                }
                            });
                            dt.rows({ page: 'current', selected: true }).remove().draw(false);
                        }
                        else if(!money_transfer_id.length)
                            alert('No money_transfer is selected!');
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
            $( dt_selector.column( 5 ).footer() ).html('₹ ' + dt_selector.cells( rows, 5, { page: 'current' } ).data().sum().toFixed(2));
        }
        else {
            $( dt_selector.column( 5 ).footer() ).html('₹ ' + dt_selector.column( 5, {page:'current'} ).data().sum().toFixed(2));
        }
    }


    /*if(all_permission.indexOf("money_transfers-delete") == -1)
        $('.buttons-delete').addClass('d-none');*/

</script>
@endpush
