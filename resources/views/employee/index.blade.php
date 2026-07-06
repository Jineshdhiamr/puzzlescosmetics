@extends('layout.main') @section('content')
    @if($errors->has('name'))
        <div class="alert alert-danger alert-dismissible text-center">
            <button type="button" class="close" data-dismiss="alert" aria-label="Close"><span
                    aria-hidden="true">&times;</span></button>{{ $errors->first('name') }}
        </div>
    @endif
    @if($errors->has('image'))
        <div class="alert alert-danger alert-dismissible text-center">
            <button type="button" class="close" data-dismiss="alert" aria-label="Close"><span
                    aria-hidden="true">&times;</span></button>{{ $errors->first('image') }}
        </div>
    @endif
    @if($errors->has('email'))
        <div class="alert alert-danger alert-dismissible text-center">
            <button type="button" class="close" data-dismiss="alert" aria-label="Close"><span
                    aria-hidden="true">&times;</span></button>{{ $errors->first('email') }}
        </div>
    @endif
    @if(session()->has('message'))
        <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button>{!! session()->get('message') !!}</div>
    @endif
    @if(session()->has('not_permitted'))
        <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert"
                aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
    @endif
    <section>
        <div class="container-fluid">
            <div class="card" style="border-radius: 24px; box-shadow: 0 10px 40px rgba(0,0,0,0.04); overflow: hidden; border: none; padding: 20px;">
                @if(in_array("employees-add", $all_permission))
                    <div class="d-flex align-items-center mb-4">
                        <a href="{{route('employees.create')}}" class="btn btn-info" style="border-radius: 12px; font-weight: 700; transform: translateY(-2px);"><i class="dripicons-plus"></i>
                            Add Employee</a>
                    </div>
                @endif
                <div class="table-responsive">
                    <table id="employee-table" class="table table-modern">
                        <thead>
                            <tr>
                                <th class="not-exported"></th>
                                <th style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Image</th>
                                <th style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">name</th>
                                <th style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Email</th>
                                <th style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Phone Number</th>
                                <th style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Department</th>
                                <th style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Address</th>
                                <th class="not-exported" style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">action</th>
                            </tr>
                        </thead>
                <tbody>
                    @foreach($lims_employee_all as $key => $employee)
                        @php $department = \App\Department::find($employee->department_id); @endphp
                        <tr data-id="{{$employee->id}}">
                            <td>{{$key}}</td>
                            @if($employee->image)
                                <td> <img src="{{url('images/employee', $employee->image)}}" height="80" width="80">
                                </td>
                            @else
                                <td>No Image</td>
                            @endif
                            <td>{{ $employee->name }}</td>
                            <td>{{ $employee->email}}</td>
                            <td>{{ $employee->phone_number}}</td>
                            <td>{{ $department->name }}</td>
                            <td>{{ $employee->address}}
                                @if($employee->city){{ ', ' . $employee->city}}@endif
                                @if($employee->state){{ ', ' . $employee->state}}@endif
                                @if($employee->postal_code){{ ', ' . $employee->postal_code}}@endif
                                @if($employee->country){{ ', ' . $employee->country}}@endif
                            </td>
                            <td>
                                <div class="btn-group">
                                    <button type="button" class="btn btn-default btn-sm dropdown-toggle" data-toggle="dropdown"
                                        aria-haspopup="true" aria-expanded="false" style="border-radius: 8px;">action
                                        <span class="caret"></span>
                                        <span class="sr-only">Toggle Dropdown</span>
                                    </button>
                                    <ul class="dropdown-menu edit-options dropdown-menu-right dropdown-default" user="menu">
                                        @if(in_array("employees-edit", $all_permission))
                                            <li>
                                                <button type="button" data-id="{{$employee->id}}" data-name="{{$employee->name}}"
                                                    data-email="{{$employee->email}}"
                                                    data-phone_number="{{$employee->phone_number}}"
                                                    data-department_id="{{$employee->department_id}}"
                                                    data-address="{{$employee->address}}" data-city="{{$employee->city}}"
                                                    data-country="{{$employee->country}}" class="edit-btn btn btn-link"
                                                    data-toggle="modal" data-target="#editModal"><i
                                                        class="dripicons-document-edit"></i> edit</button>
                                            </li>
                                        @endif
                                        <li class="divider"></li>
                                        @if(in_array("employees-delete", $all_permission))
                                            {{ Form::open(['route' => ['employees.destroy', $employee->id], 'method' => 'DELETE']) }}
                                            <li>
                                                <button type="submit" class="btn btn-link" onclick="return confirmDelete()"><i
                                                        class="dripicons-trash"></i> delete</button>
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
</section>

    <div id="editModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true"
        class="modal fade text-left">
        <div role="document" class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header d-flex align-items-center mb-4 pb-0" style="border-bottom: none;">
                    <h5 id="exampleModalLabel" class="modal-title font-weight-bold" style="font-size: 1.25rem;"><i class="dripicons-document-edit text-indigo mr-2"></i>Update Employee</h5>
                    <button type="button" data-dismiss="modal" aria-label="Close" class="close text-muted" style="opacity: 1;"><span aria-hidden="true"><i
                                class="dripicons-cross" style="font-size: 1.5rem;"></i></span></button>
                </div>
                <div class="modal-body px-4 pb-4">
                    <p class="text-muted mb-4">
                        <small><i class="fa fa-info-circle mr-1"></i> The field labels marked with * are required input fields.</small></p>
                    {!! Form::open(['route' => ['employees.update', 1], 'method' => 'put', 'files' => true]) !!}
                    <div class="row">
                        <div class="col-md-6 form-group">
                            <input type="hidden" name="employee_id" />
                            <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">name *</label>
                            <input type="text" name="name" required class="form-control" style="border-radius: 12px;">
                        </div>
                        <div class="col-md-6 form-group">
                            <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Image</label>
                            <input type="file" name="image" class="form-control" style="border-radius: 12px; padding-top: 5px;">
                        </div>
                        <div class="col-md-6 form-group">
                            <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Department *</label>
                            <select class="form-control selectpicker" name="department_id" required data-style="btn-light">
                                @foreach($lims_department_list as $department)
                                    <option value="{{$department->id}}">{{$department->name}}</option>
                                @endforeach
                            </select>
                        </div>
                        <div class="col-md-6 form-group">
                            <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Email *</label>
                            <input type="email" name="email" required class="form-control" style="border-radius: 12px;">
                        </div>
                        <div class="col-md-6 form-group">
                            <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Phone Number *</label>
                            <input type="text" name="phone_number" required class="form-control" style="border-radius: 12px;">
                        </div>
                        <div class="col-md-6 form-group">
                            <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Address</label>
                            <input type="text" name="address" class="form-control" style="border-radius: 12px;">
                        </div>
                        <div class="col-md-6 form-group">
                            <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">City</label>
                            <input type="text" name="city" class="form-control" style="border-radius: 12px;">
                        </div>
                        <div class="col-md-6 form-group">
                            <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;">Country</label>
                            <input type="text" name="country" class="form-control" style="border-radius: 12px;">
                        </div>
                    </div>
                    <div class="form-group mt-3">
                        <button type="submit" class="btn btn-info w-100" style="border-radius: 12px; font-weight: 700; text-transform: uppercase;">submit</button>
                    </div>
                    {{ Form::close() }}
                </div>
            </div>
        </div>
    </div>


@endsection

@push('scripts')
    <script type="text/javascript">

        $("ul#hrm").siblings('a').attr('aria-expanded', 'true');
        $("ul#hrm").addClass("show");
        $("ul#hrm #employee-menu").addClass("active");

        var employee_id = [];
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

        $(document).on('click', '.edit-btn', function () {
            $("#editModal input[name='employee_id']").val($(this).data('id'));
            $("#editModal input[name='name']").val($(this).data('name'));
            $("#editModal select[name='department_id']").val($(this).data('department_id'));
            $("#editModal input[name='email']").val($(this).data('email'));
            $("#editModal input[name='phone_number']").val($(this).data('phone_number'));
            $("#editModal input[name='address']").val($(this).data('address'));
            $("#editModal input[name='city']").val($(this).data('city'));
            $("#editModal input[name='country']").val($(this).data('country'));
            $('.selectpicker').selectpicker('refresh');
        });

        $('#employee-table').DataTable({
            "order": [],
            'language': {
                'lengthMenu': '_MENU_ records per page',
                "info": '<small>Showing _START_ - _END_ (_TOTAL_)</small>',
                "search": 'Search',
                'paginate': {
                    'previous': '<i class="dripicons-chevron-left"></i>',
                    'next': '<i class="dripicons-chevron-right"></i>'
                }
            },
            'columnDefs': [
                {
                    "orderable": false,
                    'targets': [0, 1, 6]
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
                        rows: ':visible',
                        stripHtml: false
                    },
                    customize: function (doc) {
                        for (var i = 1; i < doc.content[1].table.body.length; i++) {
                            if (doc.content[1].table.body[i][0].text.indexOf('<img src=') !== -1) {
                                var imagehtml = doc.content[1].table.body[i][0].text;
                                var regex = /<img.*?src=['"](.*?)['"]/;
                                var src = regex.exec(imagehtml)[1];
                                var tempImage = new Image();
                                tempImage.src = src;
                                var canvas = document.createElement("canvas");
                                canvas.width = tempImage.width;
                                canvas.height = tempImage.height;
                                var ctx = canvas.getContext("2d");
                                ctx.drawImage(tempImage, 0, 0);
                                var imagedata = canvas.toDataURL("image/png");
                                delete doc.content[1].table.body[i][0].text;
                                doc.content[1].table.body[i][0].image = imagedata;
                                doc.content[1].table.body[i][0].fit = [30, 30];
                            }
                        }
                    },
                },
                {
                    extend: 'csv',
                    text: '<i title="export to csv" class="fa fa-file-text-o"></i>',
                    exportOptions: {
                        columns: ':visible:Not(.not-exported)',
                        rows: ':visible',
                        format: {
                            body: function (data, row, column, node) {
                                if (column === 0 && (data.indexOf('<img src=') != -1)) {
                                    var regex = /<img.*?src=['"](.*?)['"]/;
                                    data = regex.exec(data)[1];
                                }
                                return data;
                            }
                        }
                    },
                },
                {
                    extend: 'print',
                    text: '<i title="print" class="fa fa-print"></i>',
                    exportOptions: {
                        columns: ':visible:Not(.not-exported)',
                        rows: ':visible',
                        stripHtml: false
                    },
                },
                {
                    text: '<i title="delete" class="dripicons-cross"></i>',
                    className: 'buttons-delete',
                    action: function (e, dt, node, config) {
                        if (user_verified == '1') {
                            employee_id.length = 0;
                            $(':checkbox:checked').each(function (i) {
                                if (i) {
                                    employee_id[i - 1] = $(this).closest('tr').data('id');
                                }
                            });
                            if (employee_id.length && confirm("Are you sure want to delete?")) {
                                $.ajax({
                                    type: 'POST',
                                    url: 'employees/deletebyselection',
                                    data: {
                                        employeeIdArray: employee_id
                                    },
                                    success: function (data) {
                                        alert(data);
                                    }
                                });
                                dt.rows({ page: 'current', selected: true }).remove().draw(false);
                            }
                            else if (!employee_id.length)
                                alert('No employee is selected!');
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
        });
    </script>
@endpush