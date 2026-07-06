@extends('layout.main') @section('content')
    @if(session()->has('message'))
        <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('message') }}</div>
    @endif
    @if(session()->has('not_permitted'))
        <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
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
    }
    .card-header h3 {
        margin: 0;
        font-weight: 800;
        color: #1e293b;
        letter-spacing: -0.025em;
        font-size: 1.5rem;
    }

    .filter-section {
        background: #f8fafc;
        padding: 2rem;
        border-radius: 20px;
        margin-bottom: 2.5rem;
        border: 1px solid #f1f5f9;
    }

    .btn-info {
        background: #4f46e5;
        border: none;
        padding: 0.75rem 1.75rem;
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

    .badge-soft {
        padding: 0.5rem 1rem;
        border-radius: 10px;
        font-weight: 700;
        font-size: 0.8rem;
    }
    .badge-soft-indigo { background: #eef2ff; color: #4338ca; border: 1px solid #e0e7ff; }
    .badge-soft-success { background: #ecfdf5; color: #059669; border: 1px solid #d1fae5; }

    .reference-no {
        color: #4338ca;
        font-weight: 800;
        letter-spacing: -0.01em;
    }
    
    .amount-text {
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
</style>

<div class="side-navbar-wrapper">
    <section>
        <div class="container-fluid">
            <div class="card mt-4">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h3><i class="dripicons-list mr-2 text-indigo"></i> Expense List</h3>
                    @if(in_array("expenses-add", $all_permission))
                        <button class="btn btn-info shadow-sm" data-toggle="modal" data-target="#expense-modal">
                            <i class="dripicons-plus mr-2"></i> Record New Expense
                        </button>
                    @endif
                </div>
                <div class="card-body p-4 p-md-5">
                    <div class="filter-section shadow-sm">
                        {!! Form::open(['route' => 'expenses.index', 'method' => 'get']) !!}
                        <div class="row align-items-end justify-content-center">
                            <div class="col-md-6">
                                <div class="form-group mb-0">
                                    <label class="font-weight-bold text-dark mb-3">Transaction Date Range</label>
                                    <div class="input-group">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text bg-white border-right-0" style="border-radius: 12px 0 0 12px; border: 1.5px solid #e2e8f0;"><i class="dripicons-calendar text-muted"></i></span>
                                        </div>
                                        <input type="text" class="daterangepicker-field form-control border-left-0"
                                            style="border-radius: 0 12px 12px 0; border: 1.5px solid #e2e8f0; font-weight: 600;"
                                            value="{{$start_date}} To {{$end_date}}" required />
                                        <input type="hidden" name="start_date" value="{{$start_date}}" />
                                        <input type="hidden" name="end_date" value="{{$end_date}}" />
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-2">
                                <button class="btn btn-primary btn-block py-2 font-weight-bold shadow-sm" type="submit" style="border-radius: 12px; height: 48px;">
                                    <i class="dripicons-search mr-2"></i> Apply
                                </button>
                            </div>
                        </div>
                        {!! Form::close() !!}
                    </div>

                    <div class="table-responsive">
                        <table id="expense-table" class="table table-hover mb-0">
                            <thead>
                                <tr>
                                    <th class="not-exported" width="40"></th>
                                    <th>Transaction Date</th>
                                    <th>Ref ID</th>
                                    <th>Payee / Category</th>
                                    <th>Warehouse</th>
                                    <th>Funding Account</th>
                                    <th class="text-right">Amount</th>
                                    <th>Docs</th>
                                    <th class="not-exported text-right" width="120">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($lims_expense_all as $key => $expense)
                                    <?php
                                        $warehouse = DB::table('warehouses')->find($expense->warehouse_id);
                                        $expense_category = DB::table('expense_categories')->find($expense->expense_category_id);
                                        $account = DB::table('accounts')->find($expense->account_id);
                                    ?>
                                    <tr data-id="{{$expense->id}}">
                                        <td>{{$key}}</td>
                                        <td>
                                            <div class="font-weight-bold text-dark">{{ date($general_setting->date_format, strtotime($expense->created_at->toDateString())) }}</div>
                                            <div class="text-muted small">{{ $expense->created_at->toTimeString() }}</div>
                                        </td>
                                        <td><span class="reference-no">{{ $expense->reference_no }}</span></td>
                                        <td>
                                            <div class="font-weight-bold text-dark">{{ $expense->party_name ?? 'General Expense' }}</div>
                                            <div class="badge-soft badge-soft-indigo mt-2">{{ $expense_category->name }}</div>
                                        </td>
                                        <td><span class="text-dark font-weight-bold">{{ $warehouse->name }}</span></td>
                                        <td><span class="badge badge-light px-3 py-2 font-weight-bold" style="border-radius: 8px;">{{ $account->name ?? 'N/A' }}</span></td>
                                        <td class="text-right amount-text">₹{{ number_format((float) $expense->amount, 0, '.', '') }}</td>
                                        <td>
                                            @if($expense->document)
                                                <a href="{{url('documents/expense/' . $expense->document)}}" class="btn btn-outline-info btn-sm rounded-circle"
                                                    target="_blank" title="View Document" style="width: 32px; height: 32px; padding: 4px;"><i class="dripicons-paperclip"></i></a>
                                            @endif
                                        </td>
                                        <td class="text-right">
                                            <div class="btn-group">
                                                <button type="button" class="btn btn-outline-primary btn-sm rounded-pill px-3 dropdown-toggle" data-toggle="dropdown"
                                                    aria-haspopup="true" aria-expanded="false">Options
                                                </button>
                                                <ul class="dropdown-menu edit-options dropdown-menu-right shadow-lg border-0" user="menu">
                                                    @if(in_array("expenses-edit", $all_permission))
                                                        <li>
                                                            <button type="button" data-id="{{$expense->id}}"
                                                                class="open-Editexpense_categoryDialog dropdown-item text-primary" data-toggle="modal"
                                                                data-target="#editModal"><i class="dripicons-document-edit mr-2"></i> Edit Expense</button>
                                                        </li>
                                                    @endif
                                                    @if(in_array("expenses-delete", $all_permission))
                                                        <li class="divider my-1"></li>
                                                        {{ Form::open(['route' => ['expenses.destroy', $expense->id], 'method' => 'DELETE']) }}
                                                        <li>
                                                            <button type="submit" class="dropdown-item text-danger w-100 text-left border-0 bg-transparent" onclick="return confirmDelete()"><i
                                                                    class="dripicons-trash mr-2"></i> Delete Expense</button>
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
                                <tr>
                                    <th colspan="6" class="text-right py-4 px-4 text-muted font-weight-bold">Grand Total Expense</th>
                                    <th class="text-right py-4 amount-text text-indigo">₹0.00</th>
                                    <th colspan="2"></th>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </section>
</div>

    <div id="editModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
        class="modal fade text-left">
        <div role="document" class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 id="exampleModalLabel" class="modal-title"><i class="dripicons-document-edit mr-2"></i> Update Expense</h5>
                    <button type="button" data-dismiss="modal" aria-label="Close" class="close"><span aria-hidden="true"><i
                                class="dripicons-cross"></i></span></button>
                </div>
                <div class="modal-body">
                    <p class="text-muted small mb-4 italic">Labels marked with * are required.</p>
                    {!! Form::open(['route' => ['expenses.update', 1], 'method' => 'put', 'files' => true]) !!}
                    <?php
                        $lims_expense_category_list = DB::table('expense_categories')->where('is_active', true)->get();
                        if (Auth::user()->role_id > 2)
                            $lims_warehouse_list = DB::table('warehouses')->where([
                                ['is_active', true],
                                ['id', Auth::user()->warehouse_id]
                            ])->get();
                        else
                            $lims_warehouse_list = DB::table('warehouses')->where('is_active', true)->get();
                    ?>
                    <div class="bg-light p-3 rounded mb-4 d-flex justify-content-between align-items-center">
                        <span class="text-muted font-weight-bold">Reference:</span>
                        <span id="reference" class="reference-no text-primary"></span>
                        <input type="hidden" name="expense_id">
                    </div>
                    
                    <div class="row">
                        <div class="col-md-6 form-group">
                            <label class="font-weight-bold text-dark">Expense Category *</label>
                            <select name="expense_category_id" class="selectpicker form-control" required
                                data-live-search="true" data-live-search-style="contains" title="Select Expense Category...">
                                @foreach($lims_expense_category_list as $expense_category)
                                    <option value="{{$expense_category->id}}">
                                        {{$expense_category->name . ' (' . $expense_category->code . ')'}}
                                    </option>
                                @endforeach
                            </select>
                        </div>
                        <div class="col-md-6 form-group">
                            <label class="font-weight-bold text-dark">Warehouse *</label>
                            <select name="warehouse_id" class="selectpicker form-control" required data-live-search="true"
                                data-live-search-style="contains" title="Select Warehouse...">
                                @foreach($lims_warehouse_list as $warehouse)
                                    <option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
                                @endforeach
                            </select>
                        </div>
                        <div class="col-md-6 form-group">
                            <label class="font-weight-bold text-dark">Date</label>
                            <input type="datetime-local" name="created_at" class="form-control">
                        </div>
                        <div class="col-md-6 form-group">
                            <label class="font-weight-bold text-dark">Amount *</label>
                            <div class="input-group">
                                <div class="input-group-prepend">
                                    <span class="input-group-text bg-white">₹</span>
                                </div>
                                <input type="number" name="amount" step="any" required class="form-control border-left-0">
                            </div>
                        </div>
                        <div class="col-md-6 form-group">
                            <label class="font-weight-bold text-dark">Account</label>
                            <select class="form-control selectpicker" name="account_id">
                                @foreach($lims_account_list as $account)
                                    @if($account->is_default)
                                        <option selected value="{{$account->id}}">{{$account->name}} [{{$account->account_no}}]
                                        </option>
                                    @else
                                        <option value="{{$account->id}}">{{$account->name}} [{{$account->account_no}}]</option>
                                    @endif
                                @endforeach
                            </select>
                        </div>
                        <div class="col-md-6 form-group">
                            <label class="font-weight-bold text-dark">Party Name</label>
                            <input type="text" name="party_name" class="form-control" placeholder="Optional party name">
                        </div>
                        <div class="col-md-12 form-group">
                            <label class="font-weight-bold text-dark">Attachment</label>
                            {{Form::file('document', array('class' => 'form-control'))}}
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="font-weight-bold text-dark">Note</label>
                        <textarea name="note" rows="3" class="form-control" placeholder="Add any extra details..."></textarea>
                    </div>
                    <div class="form-group mt-4 text-right">
                        <button type="submit" class="btn btn-info px-5">Update Expense</button>
                    </div>
                    {{ Form::close() }}
                </div>
            </div>
        </div>
    </div>


@endsection

@push('scripts')
    <script type="text/javascript">

        $("ul#expense").siblings('a').attr('aria-expanded', 'true');
        $("ul#expense").addClass("show");
        $("ul#expense #exp-list-menu").addClass("active");

        var expense_id = [];
        var user_verified = <?php echo json_encode(env('USER_VERIFIED')) ?>;
        var all_permission = <?php echo json_encode($all_permission) ?>;

        $.ajaxSetup({
            headers: {
                'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
            }
        });

        $(".daterangepicker-field").daterangepicker({
            callback: function (startDate, endDate, period) {
                var start_date = startDate.format('YYYY-MM-DD');
                var end_date = endDate.format('YYYY-MM-DD');
                var title = start_date + ' To ' + end_date;
                $(this).val(title);
                $('input[name="start_date"]').val(start_date);
                $('input[name="end_date"]').val(end_date);
            }
        });

        $(document).ready(function () {
            $('input[name="document"]').on('change', function () { if (this.files.length > 0 && this.files[0].size > 2097152) { alert('File size cannot exceed 2 MB'); $(this).val(''); } });
            $(document).on('click', 'button.open-Editexpense_categoryDialog', function () { var url = "expenses/"; var id = $(this).data('id').toString(); url = url.concat(id).concat("/edit"); $.get(url, function (data) { $('#editModal #reference').text(data['reference_no']); $("#editModal input[name='party_name']").val(data['party_name']); $("#editModal select[name='warehouse_id']").val(data['warehouse_id']); $("#editModal select[name='expense_category_id']").val(data['expense_category_id']); $("#editModal select[name='account_id']").val(data['account_id']); $("#editModal input[name='created_at']").val(moment(data['created_at']).format('YYYY-MM-DDTHH:mm')); $("#editModal input[name='amount']").val(data['amount']); $("#editModal input[name='expense_id']").val(data['id']); $("#editModal textarea[name='note']").val(data['note']); $('.selectpicker').selectpicker('refresh'); }); });
        });
        function confirmDelete() { if (confirm("Are you sure want to delete?")) { return true; } return false; }
        $('#expense-table').DataTable({
            "order": [], 'language': { 'lengthMenu': '_MENU_ records per page', "info": '<small>Showing _START_ - _END_ (_TOTAL_)</small>', "search": 'Search', 'paginate': { 'previous': '<i class="dripicons-chevron-left"></i>', 'next': '<i class="dripicons-chevron-right"></i>' } }, 'columnDefs': [{ "orderable": false, 'targets': [0, 10] }, {
                'render': function (data, type, row, meta) {
                    if (type === 'display') { data = '<div class="checkbox"><input type="checkbox" class="dt-checkboxes"><label></label></div>'; }
                    return data;
                }, 'checkboxes': { 'selectRow': true, 'selectAllRender': '<div class="checkbox"><input type="checkbox" class="dt-checkboxes"><label></label></div>' }, 'targets': [0]
            }], 'select': { style: 'multi', selector: 'td:first-child' }, 'lengthMenu': [[10, 25, 50, -1], [10, 25, 50, "All"]], dom: '<"row"lfB>rtip', buttons: [{ extend: 'pdf', text: '<i title="export to pdf" class="fa fa-file-pdf-o"></i>', exportOptions: { columns: ':visible:Not(.not-exported)', rows: ':visible' }, action: function (e, dt, button, config) { datatable_sum(dt, true); $.fn.dataTable.ext.buttons.pdfHtml5.action.call(this, e, dt, button, config); datatable_sum(dt, false); }, footer: true }, { extend: 'csv', text: '<i title="export to csv" class="fa fa-file-text-o"></i>', exportOptions: { columns: ':visible:Not(.not-exported)', rows: ':visible' }, action: function (e, dt, button, config) { datatable_sum(dt, true); $.fn.dataTable.ext.buttons.csvHtml5.action.call(this, e, dt, button, config); datatable_sum(dt, false); }, footer: true }, { extend: 'print', text: '<i title="print" class="fa fa-print"></i>', exportOptions: { columns: ':visible:Not(.not-exported)', rows: ':visible' }, action: function (e, dt, button, config) { datatable_sum(dt, true); $.fn.dataTable.ext.buttons.print.action.call(this, e, dt, button, config); datatable_sum(dt, false); }, footer: true }, { text: '<i title="delete" class="dripicons-cross"></i>', className: 'buttons-delete', action: function (e, dt, node, config) { if (user_verified == '1') { expense_id.length = 0; $(':checkbox:checked').each(function (i) { if (i) { expense_id[i - 1] = $(this).closest('tr').data('id'); } }); if (expense_id.length && confirm("Are you sure want to delete?")) { $.ajax({ type: 'POST', url: 'expenses/deletebyselection', data: { expenseIdArray: expense_id }, success: function (data) { alert(data); } }); dt.rows({ page: 'current', selected: true }).remove().draw(false); } else if (!expense_id.length) alert('No expense is selected!'); } else alert('This feature is disable for demo!'); } }, { extend: 'colvis', text: '<i title="column visibility" class="fa fa-eye"></i>', columns: ':gt(0)' },], drawCallback: function () { var api = this.api(); datatable_sum(api, false); }
        });
        function datatable_sum(dt_selector, is_calling_first) { if (dt_selector.rows('.selected').any() && is_calling_first) { var rows = dt_selector.rows('.selected').indexes(); $(dt_selector.column(7).footer()).html(dt_selector.cells(rows, 7, { page: 'current' }).data().sum().toFixed(2)); } else { $(dt_selector.column(7).footer()).html(dt_selector.cells(rows, 7, { page: 'current' }).data().sum().toFixed(2)); } }
        if (all_permission.indexOf("expenses-delete") == -1) $('.buttons-delete').addClass('d-none');

    </script>
@endpush