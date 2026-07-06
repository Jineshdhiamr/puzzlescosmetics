@extends('layout.main') 
@section('content')
@include('sale.modal_details')
<style type="text/css">
    .calendar-container {
        padding: 2rem;
        background: #f8fafc;
    }
    .calendar-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 2rem;
        background: white;
        padding: 1.5rem 2rem;
        border-radius: 1.25rem;
        box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
    }
    .calendar-header h2 {
        font-weight: 800;
        color: #1e293b;
        margin: 0;
        display: flex;
        align-items: center;
        gap: 0.75rem;
    }
    .calendar-header h2 i {
        color: #7c5cc4;
        background: rgba(124, 92, 196, 0.1);
        padding: 0.75rem;
        border-radius: 0.75rem;
    }
    .filter-bar-premium {
        background: white;
        padding: 1.5rem;
        border-radius: 1.25rem;
        box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
        margin-bottom: 2rem;
        border: 1px solid #f1f5f9;
    }
    .filter-group label {
        font-size: 0.75rem;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 0.05em;
        color: #64748b;
        margin-bottom: 0.5rem;
        display: block;
    }
    .legend-item {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        font-size: 0.875rem;
        color: #475569;
        font-weight: 600;
    }
    .legend-color {
        width: 12px;
        height: 12px;
        border-radius: 3px;
    }
</style>

<section class="calendar-container">
    <div class="container-fluid">
        <div class="calendar-header">
            <div>
                <h2><i class="dripicons-calendar"></i> Delivery Calendar</h2>
                <p class="text-muted mb-0 mt-1">Track and manage your pending deliveries in real-time.</p>
            </div>
            <div class="d-flex gap-4 align-items-center">
                <div class="legend-item">
                    <div class="legend-color" style="background: #7c5cc4;"></div>
                    <span>Pending Delivery</span>
                </div>
                <div class="badge badge-soft-primary px-3 py-2 rounded-pill font-weight-bold" style="background: rgba(124, 92, 196, 0.1); color: #7c5cc4;">
                    <i class="fa fa-info-circle mr-1"></i> Active View
                </div>
            </div>
        </div>

        <!-- Filter Bar -->
        <div class="filter-bar-premium">
            <div class="row align-items-center">
                <div class="col-md-4 filter-group">
                    <label><i class="dripicons-location"></i> Select Warehouse</label>
                    <select id="warehouse_id" class="selectpicker form-control" data-live-search="true" title="All Warehouses">
                        <option value="">All Warehouses</option>
                        @foreach($lims_warehouse_list as $warehouse)
                        <option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
                        @endforeach
                    </select>
                </div>
                <div class="col-md-4 filter-group">
                    <label><i class="dripicons-user"></i> Select Biller</label>
                    <select id="biller_id" class="selectpicker form-control" data-live-search="true" title="All Billers">
                        <option value="">All Billers</option>
                        @foreach($lims_biller_list as $biller)
                        <option value="{{$biller->id}}">{{$biller->name}}</option>
                        @endforeach
                    </select>
                </div>
                <div class="col-md-4 text-right pt-3">
                    <button class="btn btn-outline-secondary rounded-pill px-4" onclick="window.location.reload()"><i class="dripicons-clockwise"></i> Reset Filters</button>
                </div>
            </div>
        </div>

        <!-- Main Calendar Card -->
        <div class="card shadow-lg border-0 rounded-lg overflow-hidden">
            <div class="card-body p-0">
                <div id='calendar'></div>
            </div>
        </div>
    </div>
</section>

<!-- Advanced Sale Detail Modal -->
<div id="calendar-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true" class="modal fade text-left">
    <div role="document" class="modal-dialog modal-lg">
        <div class="modal-content border-0 shadow-lg" style="border-radius: 1.5rem;">
            <div class="modal-header border-0 pb-0 pt-4 px-4">
                <h5 id="exampleModalLabel" class="modal-title font-weight-bold" style="color: #1e293b; font-size: 1.25rem;">
                    <i class="dripicons-to-do mr-2" style="color: #7c5cc4;"></i> Delivery Details
                </h5>
                <button type="button" data-dismiss="modal" aria-label="Close" class="close" style="font-size: 1.5rem;"><span aria-hidden="true">&times;</span></button>
            </div>
            <div class="modal-body p-4">
                <div class="row mb-4">
                    <div class="col-md-7">
                        <div class="p-4 rounded-xl bg-white border shadow-sm mb-3" style="border-radius: 1.25rem; border-left: 5px solid #7c5cc4 !important;">
                            <p class="text-uppercase text-muted small font-weight-bold mb-2">Customer Information</p>
                            <h3 id="modal-customer" class="font-weight-bold mb-1" style="color: #1e293b;"></h3>
                            <a href="javascript:void(0)" id="modal-reference" class="text-primary font-weight-bold view-sale-details" style="font-size: 0.9rem;" data-id="" title="View Sale Details"></a>
                            
                            <div class="row mt-4 pt-3 border-top">
                                <div class="col-6">
                                    <p class="text-uppercase text-muted small font-weight-bold mb-1">Warehouse</p>
                                    <p id="modal-warehouse" class="font-weight-bold text-dark mb-0"></p>
                                </div>
                                <div class="col-6">
                                    <p class="text-uppercase text-muted small font-weight-bold mb-1">Biller</p>
                                    <p id="modal-biller" class="font-weight-bold text-dark mb-0"></p>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-5">
                        <div class="p-4 rounded-xl shadow-sm h-100" style="border-radius: 1.25rem; background: linear-gradient(135deg, #1e293b 0%, #334155 100%); color: white;">
                            <p class="text-uppercase small font-weight-bold mb-3" style="opacity: 0.8;">Payment Summary</p>
                            <div class="d-flex justify-content-between mb-2">
                                <span style="opacity: 0.7;">Total Amount:</span>
                                <span id="modal-total" class="font-weight-bold"></span>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span style="opacity: 0.7;">Received:</span>
                                <span id="modal-paid" class="font-weight-bold text-success"></span>
                            </div>
                            <div class="pt-3 mt-3 border-top" style="border-color: rgba(255,255,255,0.1) !important;">
                                <div class="d-flex justify-content-between align-items-center">
                                    <span class="font-weight-bold">Due Balance:</span>
                                    <span id="modal-due" class="h4 font-weight-bold text-warning mb-0"></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="row px-3">
                    <div class="col-md-12">
                        <div class="mb-4">
                            <p class="text-uppercase text-muted small font-weight-bold mb-2 d-flex align-items-center">
                                <i class="dripicons-document-edit mr-2 text-primary"></i> Logistics & Notes
                            </p>
                            <div id="modal-stickering" class="p-3 border-0 bg-light rounded-lg" style="min-height: 60px; font-style: italic; color: #475569;"></div>
                        </div>
                        <div class="mb-4">
                            <p class="text-uppercase text-muted small font-weight-bold mb-2 d-flex align-items-center">
                                <i class="dripicons-list mr-2 text-primary"></i> Order Items
                            </p>
                            <div id="modal-items" class="premium-items-list"></div>
                        </div>
                        <div>
                            <p class="text-uppercase text-muted small font-weight-bold mb-2 d-flex align-items-center">
                                <i class="dripicons-paperclip mr-2 text-primary"></i> Documents
                            </p>
                            <div id="modal-attachments" class="d-flex flex-wrap gap-2"></div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer border-0 p-4">
                <button type="button" class="btn btn-light btn-lg px-5 rounded-pill font-weight-bold" data-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>

@endsection

@push('scripts')
<script src='https://cdn.jsdelivr.net/npm/fullcalendar@6.1.10/index.global.min.js'></script>

<script type="text/javascript">
    document.addEventListener('DOMContentLoaded', function() {
        var calendarEl = document.getElementById('calendar');
        var calendar = new FullCalendar.Calendar(calendarEl, {
            initialView: 'dayGridMonth',
            headerToolbar: {
                left: 'prev,next today',
                center: 'title',
                right: 'dayGridMonth,dayGridWeek,dayGridDay'
            },
            buttonText: {
                month: 'Month',
                week: 'Week',
                day: 'Day'
            },
            themeSystem: 'bootstrap',
            height: 'auto',
            minHeight: 700,
            fixedWeekCount: false,
            events: {
                url: "{{ route('sale.calendarData') }}",
                extraParams: function() {
                    return {
                        warehouse_id: $('#warehouse_id').val(),
                        biller_id: $('#biller_id').val()
                    };
                }
            },
            eventClick: function(info) {
                var event = info.event;
                var props = event.extendedProps;
                
                $('#modal-customer').text(props.customer_name);
                $('#modal-reference').text(props.reference_no).attr('data-id', event.id);
                $('#modal-warehouse').text(props.warehouse_name);
                $('#modal-biller').text(props.biller_name);
                $('#modal-total').text('₹ ' + props.grand_total);
                $('#modal-paid').text('₹ ' + props.paid_amount);
                $('#modal-due').text('₹ ' + props.due_amount);
                $('#modal-stickering').html(props.stickering_details);
                $('#modal-items').html(props.items_html);
                $('#modal-attachments').html(props.attachments || '<span class="badge badge-light border text-muted py-2 px-3"><i class="fa fa-info-circle mr-1"></i> No attachments available for this sale</span>');
                
                $('#calendar-modal').modal('show');
            },
            eventTimeFormat: {
                hour: '2-digit',
                minute: '2-digit',
                meridiem: false
            },
            dayMaxEvents: 3,
            displayEventTime: false,
            loading: function(isLoading) {
                if (isLoading) {
                    $('#calendar').css('opacity', '0.5');
                } else {
                    $('#calendar').css('opacity', '1');
                }
            }
        });
        
        calendar.render();

        // Handle filters
        $('#warehouse_id, #biller_id').on('change', function() {
            calendar.refetchEvents();
        });
        
        // Initial sizing fix
        setTimeout(function() {
            calendar.updateSize();
        }, 300);

        $(document).on('click', '.view-sale-details', function() {
            var id = $(this).attr('data-id');
            if(!id) return;
            
            // Show loading state if needed
            $(this).css('opacity', '0.5');
            
            $.get("{{ url('sales/get_sale_data') }}/" + id, function(sale) {
                $('.view-sale-details').css('opacity', '1');
                $('#calendar-modal').modal('hide');
                saleDetails(sale);
            });
        });
    });
</script>
@include('sale.sale_details_js')

<style>
    #calendar {
        font-family: 'Inter', 'Roboto', 'Nunito', sans-serif;
        background: #fff;
    }
    
    .fc {
        border: none !important;
    }

    .fc .fc-toolbar-title {
        font-size: 1.6rem;
        font-weight: 700;
        color: #1c223b;
        letter-spacing: -0.5px;
    }

    .fc .fc-toolbar {
        padding: 1.5rem 1.5rem 1rem !important;
        margin-bottom: 0 !important;
    }

    .fc .fc-button-primary {
        background-color: #f8f9fa;
        border-color: #e2e8f0;
        color: #4a5568;
        font-weight: 600;
        text-transform: none;
        padding: 0.5rem 1rem;
        transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
        box-shadow: 0 1px 2px rgba(0,0,0,0.05);
    }

    .fc .fc-button-primary:hover {
        background-color: #edf2f7;
        border-color: #cbd5e0;
        color: #2d3748;
    }

    .fc .fc-button-primary:not(:disabled).fc-button-active, 
    .fc .fc-button-primary:not(:disabled):active {
        background-color: #7c5cc4;
        color: #fff;
        border-color: #7c5cc4;
        box-shadow: 0 4px 6px -1px rgba(124, 92, 196, 0.4);
    }

    .fc .fc-button-primary:focus {
        box-shadow: 0 0 0 3px rgba(124, 92, 196, 0.2) !important;
    }

    /* Event Styling - Premium Google Look */
    .fc-event, .fc-h-event {
        background-color: #7c5cc4 !important;
        border: none !important;
        border-radius: 6px !important;
        padding: 3px 8px !important;
        font-size: 0.82rem !important;
        margin-top: 2px !important;
        box-shadow: 0 2px 4px rgba(124, 92, 196, 0.15) !important;
        cursor: pointer;
        transition: transform 0.1s ease;
    }

    .fc-event:hover {
        transform: translateY(-1px);
        box-shadow: 0 4px 6px rgba(124, 92, 196, 0.25) !important;
    }

    .fc-event-title {
        font-weight: 600 !important;
        color: #fff !important;
    }

    /* Grid Styling */
    .fc .fc-daygrid-day-top {
        padding: 8px 8px 0;
    }

    .fc .fc-daygrid-day-number {
        font-size: 0.9rem;
        font-weight: 600;
        color: #718096;
        width: 28px;
        height: 28px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 8px;
        transition: all 0.2s;
    }

    .fc .fc-day-today .fc-daygrid-day-number {
        background-color: #7c5cc4;
        color: #fff;
        box-shadow: 0 4px 6px rgba(124, 92, 196, 0.3);
    }

    .fc .fc-daygrid-day:hover {
        background-color: #fbfcfe;
    }

    .fc th {
        border: none !important;
        background: #f8fafc;
        padding: 12px 0 !important;
        color: #64748b;
        text-transform: uppercase;
        font-size: 0.7rem;
        font-weight: 800;
        letter-spacing: 0.05em;
    }

    .fc td {
        border-color: #f1f5f9 !important;
    }

    /* Custom Scrollbar */
    #calendar::-webkit-scrollbar { width: 6px; }
    #calendar::-webkit-scrollbar-track { background: #f1f1f1; }
    #calendar::-webkit-scrollbar-thumb { background: #cbd5e0; border-radius: 10px; }

    /* Gap Utility */
    .gap-2 { gap: 0.5rem; }
    .opacity-100 { opacity: 1 !important; }
    .rounded-lg { border-radius: 0.75rem !important; }
</style>
@endpush

