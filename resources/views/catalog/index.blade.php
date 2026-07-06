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
        letter-spacing: 0.02em;
    }
    .badge-soft-indigo { background: #eef2ff; color: #4338ca; border: 1px solid #e0e7ff; }
    
    .catalog-name {
        color: #1e293b;
        font-weight: 800;
        font-size: 1.1rem;
        letter-spacing: -0.01em;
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
    .dropdown-item i {
        margin-right: 0.75rem;
        width: 16px;
        text-align: center;
    }
</style>

<div class="side-navbar-wrapper">
    <section>
        <div class="container-fluid">
            <div class="card">
                <div class="card-header">
                    <h4><i class="dripicons-view-thumb mr-2 text-indigo"></i> Catalog List</h4>
                    <a href="{{route('catalog.create')}}" class="btn btn-info shadow-sm">
                        <i class="dripicons-plus mr-2"></i> New Catalog
                    </a>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table id="catalog-table" class="table table-hover mb-0">
                            <thead>
                                <tr>
                                    <th class="not-exported" width="40"></th>
                                    <th>Catalog Specification</th>
                                    <th>Creation Date</th>
                                    <th>Managed By</th>
                                    <th class="not-exported" width="120">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($lims_catalog_all as $key => $catalog)
                                    <tr data-id="{{$catalog->id}}">
                                        <td>{{$key}}</td>
                                        <td>
                                            <span class="catalog-name">{{ $catalog->name }}</span>
                                        </td>
                                        <td>
                                            <div class="font-weight-bold">{{ date('d-M-Y', strtotime($catalog->created_at)) }}</div>
                                            <div class="text-muted small">{{ date('h:i A', strtotime($catalog->created_at)) }}</div>
                                        </td>
                                        <td>
                                            <span class="badge-soft badge-soft-indigo">
                                                <i class="fa fa-user-circle mr-1"></i> {{ $catalog->creator->name ?? 'System' }}
                                            </span>
                                        </td>
                                        <td>
                                            <div class="btn-group">
                                                <button type="button" class="btn btn-outline-primary btn-sm rounded-pill px-3 dropdown-toggle" data-toggle="dropdown"
                                                    aria-haspopup="true" aria-expanded="false">Options
                                                </button>
                                                <ul class="dropdown-menu edit-options dropdown-menu-right shadow-lg border-0" user="menu">
                                                    <li>
                                                        <a href="{{ route('catalog.download_pdf', $catalog->id) }}" class="dropdown-item text-primary">
                                                            <i class="dripicons-download"></i> Download PDF
                                                        </a>
                                                    </li>
                                                    <li class="divider my-1"></li>
                                                    {{ Form::open(['route' => ['catalog.destroy', $catalog->id], 'method' => 'DELETE']) }}
                                                    <li>
                                                        <button type="submit" class="dropdown-item text-danger w-100 text-left border-0 bg-transparent" onclick="return confirmDelete()">
                                                            <i class="dripicons-trash"></i> Delete Catalog
                                                        </button>
                                                    </li>
                                                    {{ Form::close() }}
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

@endsection

@push('scripts')
    <script type="text/javascript">
        $("ul#setting").siblings('a').attr('aria-expanded', 'true');
        $("ul#setting").addClass("show");
        // Assuming we might add a catalog menu later, for now we don't have a specific sidebar link for it besides what we added to header

        function confirmDelete() {
            if (confirm("Are you sure want to delete?")) {
                return true;
            }
            return false;
        }

        $('#catalog-table').DataTable({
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
                    'targets': [0, 4]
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
                },
                {
                    extend: 'csv',
                    text: '<i title="export to csv" class="fa fa-file-text-o"></i>',
                    exportOptions: {
                        columns: ':visible:Not(.not-exported)',
                        rows: ':visible'
                    },
                },
                {
                    extend: 'print',
                    text: '<i title="print" class="fa fa-print"></i>',
                    exportOptions: {
                        columns: ':visible:Not(.not-exported)',
                        rows: ':visible'
                    },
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