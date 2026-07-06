@extends('layout.main') @section('content')

@if(session()->has('message'))
  <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('message') }}</div>
@endif
@if(session()->has('not_permitted'))
  <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
@endif

<section>
    <div class="container-fluid">
        <div class="card">
            <div class="card-header mt-2">
                <h3 class="text-center">System Logs Filter</h3>
            </div>
            <div class="card-body">
                <div class="row align-items-end">
                    <div class="col-md-3 form-group">
                        <label><strong>Start Date</strong></label>
                        <input type="date" class="form-control" name="start_date" id="start_date">
                    </div>
                    <div class="col-md-3 form-group">
                        <label><strong>End Date</strong></label>
                        <input type="date" class="form-control" name="end_date" id="end_date">
                    </div>
                    <div class="col-md-2 form-group">
                        <label><strong>User</strong></label>
                        <select id="user_name" name="user_name" class="form-control selectpicker" data-live-search="true" data-live-search-style="contains" title="Select User...">
                            <option value="">All Users</option>
                            @foreach($users as $user)
                                <option value="{{$user}}">{{$user}}</option>
                            @endforeach
                        </select>
                    </div>
                    <div class="col-md-2 form-group">
                        <label><strong>Action Type</strong></label>
                        <select id="action_type" name="action_type" class="form-control selectpicker" title="Select Action...">
                            <option value="">All</option>
                            <option value="CREATE">CREATE</option>
                            <option value="UPDATE">UPDATE</option>
                            <option value="DELETE">DELETE</option>
                        </select>
                    </div>
                    <div class="col-md-2 form-group">
                        <label><strong>Module</strong></label>
                        <select id="module_name" name="module_name" class="form-control selectpicker" data-live-search="true" data-live-search-style="contains" title="Select Module...">
                            <option value="">All</option>
                            @foreach($modules as $module)
                                <option value="{{$module}}">{{$module}}</option>
                            @endforeach
                        </select>
                    </div>
                </div>
                <!-- Optional Time Range can be added via a combined datetime picker, but standard datatables + date is typically enough -->
            </div>
        </div>
    </div>
    <div class="table-responsive">
        <table id="system_log-table" class="table table-hover" style="width: 100%">
            <thead>
                <tr>
                    <th>No.</th>
                    <th>Date</th>
                    <th>Time</th>
                    <th>User</th>
                    <th>Module</th>
                    <th>Action</th>
                    <th>Description</th>
                </tr>
            </thead>
            <tbody>
            </tbody>
        </table>
    </div>
</section>

@endsection

@push('scripts')
<script type="text/javascript">
    $("ul#setting").siblings('a').attr('aria-expanded','true');
    $("ul#setting").addClass("show");
    $("ul#setting #system-logs-menu").addClass("active");

    var table = $('#system_log-table').DataTable( {
        "processing": true,
        "serverSide": true,
        "ajax": {
            "url": "{{route('system_logs.logData')}}",
            "type": "post",
            "headers": {
                'X-CSRF-TOKEN': "{{ csrf_token() }}"
            },
            "data": function(d) {
                d.start_date = $("#start_date").val();
                d.end_date = $("#end_date").val();
                d.user_name = $("#user_name").val();
                d.action_type = $("#action_type").val();
                d.module_name = $("#module_name").val();
            }
        },
        "columns": [
            {"data": "key"},
            {"data": "log_date"},
            {"data": "log_time"},
            {"data": "user_name"},
            {"data": "module_name"},
            {"data": "action_type"},
            {"data": "description"}
        ],
        'language': {
            'lengthMenu': '_MENU_ records per page',
             "info":      '<small>Showing _START_ - _END_ (_TOTAL_)</small>',
            "search":  'Search',
            'paginate': {
                    'previous': '<i class="dripicons-chevron-left"></i>',
                    'next': '<i class="dripicons-chevron-right"></i>'
            }
        },
        order:[['1', 'desc']],
        "columnDefs": [
            {
                "orderable": false,
                "targets": [0, 6]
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
                }
            },
            {
                extend: 'csv',
                text: '<i title="export to csv" class="fa fa-file-text-o"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible'
                }
            },
            {
                extend: 'print',
                text: '<i title="print" class="fa fa-print"></i>',
                exportOptions: {
                    columns: ':visible:Not(.not-exported)',
                    rows: ':visible'
                }
            },
            {
                extend: 'colvis',
                text: '<i title="column visibility" class="fa fa-eye"></i>',
                columns: ':gt(0)'
            },
        ],
    });

    $('#start_date, #end_date, #user_name, #action_type, #module_name').on('change', function() {
        table.draw();
    });
</script>
@endpush
