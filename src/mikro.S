.intel_syntax noprefix
# DK MIKRO 0.2.0. All application logic is x86-64 assembly.
# System V AMD64 ABI; host GTK3/GStreamer/Cairo provide OS services and codecs.
.macro ptr reg, sym
 lea \reg, [rip+\sym]
.endm
.macro str name, value
 \name: .asciz "\value"
.endm
.macro connect obj, sig, fn
 mov rdi, [rip+\obj]
 ptr rsi, \sig
 ptr rdx, \fn
 xor ecx, ecx
 xor r8d, r8d
 xor r9d, r9d
 call g_signal_connect_data
.endm
.macro button name, fn
 ptr rdi, \name
 call gtk_button_new_with_label
 mov rbx, rax
 mov rdi, rax
 ptr rsi, clicked
 ptr rdx, \fn
 xor ecx, ecx
 xor r8d, r8d
 xor r9d, r9d
 call g_signal_connect_data
 mov rdi, [rip+bar]
 mov rsi, rbx
 xor edx, edx
 xor ecx, ecx
 xor r8d, r8d
 call gtk_box_pack_start
.endm
.macro pro
 push rbp
 mov rbp, rsp
.endm
.macro ret0
 xor eax,eax
 leave
 ret
.endm
.section .rodata
str title, "DK MIKRO | HYRULE 128K"
str heading, "DK MIKRO     /     HYRULE 128K"
str idle_title, "DK MIKRO"
str idle_sub, "GOLD CARTRIDGE / 128K"
str idle_font, "monospace"
str ready, "INSERT MEDIA  |  MP4 / MKV / WEBM / MP3"
str playing, "PLAYING"
str paused, "PAUSED"
str stopped, "STOPPED"
str ended, "END OF MEDIA"
str error, "PLAYBACK ERROR - check system codecs or file"
str openlbl, "OPEN"
str playlbl, "PLAY / PAUSE"
str stoplbl, "STOP"
str backlbl, "<< 5s"
str nextlbl, "5s >>"
str fulllbl, "FULLSCREEN"
str mutelbl, "MUTE"
str looplbl, "LOOP"
str dest, "destroy"
str clicked, "clicked"
str drawsig, "draw"
str changed, "value-changed"
str playbin, "playbin"
str appsink, "appsink"
str fake, "fakesink"
str video_sink, "video-sink"
str audio_sink, "audio-sink"
str uri, "uri"
str volprop, "volume"
str capsstr, "video/x-raw,format=BGRx"
str maxbuf, "max-buffers"
str drop, "drop"
str widthstr, "width"
str heightstr, "height"
str cancel, "Cancel"
str choose, "Open media"
str accept, "Open"
str testflag, "--test"
str noinit, "DK MIKRO: GTK display or GStreamer unavailable"
str firstframe, "DK MIKRO: decoded video frame"
str testdone, "DK MIKRO: reached end of media"
str css, "window {background:#17251a;color:#e7ce83;} box {background:#17251a;} button {background-image:none;background-color:#334d2a;color:#f4dc91;border:1px solid #b59b4e;border-radius:0;padding:7px;} button:hover {background-color:#526f36;} label {color:#e7ce83;font-family:monospace;font-weight:bold;} scale trough {background:#27382a;border-radius:0;} scale highlight {background:#91a64b;} scale slider {background:#d9b758;border-radius:0;}"
.align 8
zero: .double 0.0
one: .double 1.0
hundred: .double 100.0
step: .double 0.1
billion: .double 1000000000.0
gold_r: .double 0.85
gold_g: .double 0.72
gold_b: .double 0.35
font_big: .double 32.0
font_small: .double 14.0
idle_x: .double 24.0
idle_y: .double 70.0
idle_y2: .double 100.0
.section .bss
.align 8
win: .skip 8
bar: .skip 8
root: .skip 8
canvas: .skip 8
status: .skip 8
seek: .skip 8
volume: .skip 8
player: .skip 8
sink: .skip 8
bus: .skip 8
sample: .skip 8
position: .skip 8
duration: .skip 8
argpath: .skip 8
argc_save: .skip 8
argv_save: .skip 8
playing_flag: .skip 4
loaded: .skip 4
updating: .skip 4
full: .skip 4
muted: .skip 4
looping: .skip 4
test: .skip 4
seen: .skip 4
exitcode: .skip 4
.section .text
.global main
main:
 pro
 push rbx
 sub rsp,8
 mov [rip+argc_save], rdi
 mov [rip+argv_save], rsi
 cmp edi,2
 jl .init
 mov rbx,[rsi+8]
 mov rdi,rbx
 ptr rsi,testflag
 call strcmp
 test eax,eax
 jne .arg
 cmp dword ptr [rip+argc_save],3
 jl .init
 mov dword ptr [rip+test],1
 mov rax,[rip+argv_save]
 mov rbx,[rax+16]
.arg: mov [rip+argpath],rbx
.init:
 xor edi,edi
 xor esi,esi
 call gst_init
 xor edi,edi
 xor esi,esi
 call gtk_init_check
 test eax,eax
 jz .fail
 ptr rdi,playbin
 xor esi,esi
 call gst_element_factory_make
 mov [rip+player],rax
 test rax,rax
 jz .fail
 ptr rdi,appsink
 xor esi,esi
 call gst_element_factory_make
 mov [rip+sink],rax
 test rax,rax
 jz .fail
 ptr rdi,capsstr
 call gst_caps_from_string
 mov rbx,rax
 mov rdi,[rip+sink]
 mov rsi,rbx
 call gst_app_sink_set_caps
 mov rdi,rbx
 call gst_mini_object_unref
 mov rdi,[rip+sink]
 mov esi,1
 call gst_app_sink_set_max_buffers
 mov rdi,[rip+sink]
 mov esi,1
 call gst_app_sink_set_drop
 mov rdi,[rip+player]
 ptr rsi,video_sink
 mov rdx,[rip+sink]
 xor ecx,ecx
 xor eax,eax
 call g_object_set
 cmp dword ptr [rip+test],0
 je .bus
 ptr rdi,fake
 xor esi,esi
 call gst_element_factory_make
 test rax,rax
 jz .fail
 mov rdi,[rip+player]
 ptr rsi,audio_sink
 mov rdx,rax
 xor ecx,ecx
 xor eax,eax
 call g_object_set
.bus:
 mov rdi,[rip+player]
 call gst_element_get_bus
 mov [rip+bus],rax
 xor edi,edi
 call gtk_window_new
 mov [rip+win],rax
 mov rdi,rax
 ptr rsi,title
 call gtk_window_set_title
 mov rdi,[rip+win]
 mov esi,800
 mov edx,540
 call gtk_window_set_default_size
 connect win,dest,quit
 mov edi,1
 mov esi,6
 call gtk_box_new
 mov [rip+root],rax
 mov rdi,[rip+win]
 mov rsi,rax
 call gtk_container_add
 mov rdi,[rip+root]
 mov esi,12
 call gtk_container_set_border_width
 ptr rdi,heading
 call gtk_label_new
 mov rsi,rax
 mov rdi,[rip+root]
 xor edx,edx
 xor ecx,ecx
 xor r8d,r8d
 call gtk_box_pack_start
 call gtk_drawing_area_new
 mov [rip+canvas],rax
 mov rdi,[rip+root]
 mov rsi,rax
 mov edx,1
 mov ecx,1
 xor r8d,r8d
 call gtk_box_pack_start
 connect canvas,drawsig,draw
 xor edi,edi
 movsd xmm0,[rip+zero]
 movsd xmm1,[rip+hundred]
 movsd xmm2,[rip+step]
 call gtk_scale_new_with_range
 mov [rip+seek],rax
 mov rdi,rax
 xor esi,esi
 call gtk_scale_set_draw_value
 mov rdi,[rip+root]
 mov rsi,[rip+seek]
 xor edx,edx
 xor ecx,ecx
 xor r8d,r8d
 call gtk_box_pack_start
 connect seek,changed,seek_cb
 xor edi,edi
 mov esi,5
 call gtk_box_new
 mov [rip+bar],rax
 mov rdi,[rip+root]
 mov rsi,rax
 xor edx,edx
 xor ecx,ecx
 xor r8d,r8d
 call gtk_box_pack_start
 button openlbl,open_cb
 button backlbl,back_cb
 button playlbl,play_cb
 button stoplbl,stop_cb
 button nextlbl,next_cb
 button fulllbl,full_cb
 button looplbl,loop_cb
 button mutelbl,mute_cb
 xor edi,edi
 movsd xmm0,[rip+zero]
 movsd xmm1,[rip+one]
 movsd xmm2,[rip+step]
 call gtk_scale_new_with_range
 mov [rip+volume],rax
 mov rdi,rax
 movsd xmm0,[rip+one]
 call gtk_range_set_value
 mov rdi,[rip+volume]
 xor esi,esi
 call gtk_scale_set_draw_value
 mov rdi,[rip+bar]
 mov rsi,[rip+volume]
 mov edx,1
 mov ecx,1
 xor r8d,r8d
 call gtk_box_pack_start
 connect volume,changed,volume_cb
 ptr rdi,ready
 call gtk_label_new
 mov [rip+status],rax
 mov rdi,[rip+root]
 mov rsi,rax
 xor edx,edx
 xor ecx,ecx
 xor r8d,r8d
 call gtk_box_pack_start
 call gtk_css_provider_new
 mov rbx,rax
 mov rdi,rax
 ptr rsi,css
 mov rdx,-1
 xor ecx,ecx
 call gtk_css_provider_load_from_data
 call gdk_screen_get_default
 mov rdi,rax
 mov rsi,rbx
 mov edx,800
 call gtk_style_context_add_provider_for_screen
 mov rdi,rbx
 call g_object_unref
 mov rdi,[rip+win]
 call gtk_widget_show_all
 mov edi,30
 ptr rsi,tick
 xor edx,edx
 call g_timeout_add
 mov rdi,[rip+argpath]
 test rdi,rdi
 jz .run
 call load
.run: call gtk_main
 mov rdi,[rip+player]
 mov esi,1
 call gst_element_set_state
 mov eax,[rip+exitcode]
 add rsp,8
 pop rbx
 leave
 ret
.fail: ptr rdi,noinit
 call puts
 mov eax,1
 add rsp,8
 pop rbx
 leave
 ret
quit: pro
 call gtk_main_quit
 ret0
# rdi = status text
setstatus:
 mov rsi,rdi
 mov rdi,[rip+status]
 jmp gtk_label_set_text
# rdi = file path, converted to a proper file URI (including relative paths)
load: pro
 push rbx
 sub rsp,8
 mov rbx,rdi
 mov rdi,[rip+player]
 mov esi,1
 call gst_element_set_state
 mov rdi,[rip+sample]
 test rdi,rdi
 jz .nosample
 call gst_mini_object_unref
 mov qword ptr [rip+sample],0
.nosample:
 mov rdi,[rip+canvas]
 call gtk_widget_queue_draw
 mov rdi,rbx
 xor esi,esi
 call g_canonicalize_filename
 mov rbx,rax
 mov rdi,rax
 xor esi,esi
 xor edx,edx
 call g_filename_to_uri
 mov [rsp],rax
 mov rdi,rbx
 call g_free
 mov rdx,[rsp]
 test rdx,rdx
 jz .bad
 mov rdi,[rip+player]
 ptr rsi,uri
 xor ecx,ecx
 xor eax,eax
 call g_object_set
 mov rdi,[rsp]
 call g_free
 mov dword ptr [rip+loaded],1
 mov dword ptr [rip+seen],0
 mov dword ptr [rip+playing_flag],1
 mov rdi,[rip+player]
 mov esi,4
 call gst_element_set_state
 ptr rdi,playing
 call setstatus
 jmp .return
.bad: ptr rdi,error
 call setstatus
.return: add rsp,8
 pop rbx
 leave
 ret
open_cb: pro
 push rbx
 sub rsp,8
 ptr rdi,choose
 mov rsi,[rip+win]
 xor edx,edx
 ptr rcx,cancel
 mov r8d,-6
 ptr r9,accept
 sub rsp,16
 mov qword ptr [rsp],-3
 mov qword ptr [rsp+8],0
 xor eax,eax
 call gtk_file_chooser_dialog_new
 add rsp,16
 mov rbx,rax
 mov rdi,rax
 call gtk_dialog_run
 cmp eax,-3
 jne .close
 mov rdi,rbx
 call gtk_file_chooser_get_filename
 mov [rsp],rax
 test rax,rax
 jz .close
 mov rdi,rax
 call load
 mov rdi,[rsp]
 call g_free
.close: mov rdi,rbx
 call gtk_widget_destroy
 add rsp,8
 pop rbx
 leave
 ret
play_cb: pro
 cmp dword ptr [rip+loaded],0
 je .open
 xor dword ptr [rip+playing_flag],1
 mov rdi,[rip+player]
 mov esi,3
 add esi,[rip+playing_flag]
 call gst_element_set_state
 ptr rdi,paused
 cmp dword ptr [rip+playing_flag],0
 je .label
 ptr rdi,playing
.label: call setstatus
 ret0
.open: call open_cb
 ret0
stop_cb: pro
 mov dword ptr [rip+playing_flag],0
 mov rdi,[rip+player]
 mov esi,2
 call gst_element_set_state
 ptr rdi,stopped
 call setstatus
 ret0
# rdx = seek target ns
seek_to: pro
 test rdx,rdx
 jns .positive
 xor edx,edx
.positive: mov rdi,[rip+player]
 mov esi,3
 mov rcx,rdx
 mov edx,5
 call gst_element_seek_simple
 ret0
back_cb: pro
 mov rdx,[rip+position]
 mov rax,5000000000
 sub rdx,rax
 call seek_to
 ret0
next_cb: pro
 mov rdx,[rip+position]
 mov rax,5000000000
 add rdx,rax
 call seek_to
 ret0
seek_cb: pro
 cmp dword ptr [rip+updating],0
 jne .out
 cmp qword ptr [rip+duration],0
 jle .out
 call gtk_range_get_value
 divsd xmm0,[rip+hundred]
 cvtsi2sd xmm1,qword ptr [rip+duration]
 mulsd xmm0,xmm1
 cvttsd2si rdx,xmm0
 call seek_to
.out: ret0
full_cb: pro
 xor dword ptr [rip+full],1
 mov rdi,[rip+win]
 cmp dword ptr [rip+full],0
 je .undo
 call gtk_window_fullscreen
 ret0
.undo: call gtk_window_unfullscreen
 ret0
loop_cb: pro
 xor dword ptr [rip+looping],1
 mov esi,[rip+looping]
 call gtk_widget_set_opacity_dummy
 ret0
# toggle button text via opacity, without requiring more widget types
 gtk_widget_set_opacity_dummy:
 test esi,esi
 jz .normal
 movsd xmm0,[rip+step]
 addsd xmm0,[rip+step]
 addsd xmm0,[rip+step]
 addsd xmm0,[rip+step]
 jmp gtk_widget_set_opacity
.normal: movsd xmm0,[rip+one]
 jmp gtk_widget_set_opacity
mute_cb: pro
 xor dword ptr [rip+muted],1
 mov esi,[rip+muted]
 call gtk_widget_set_opacity_dummy
 mov rdi,[rip+volume]
 call volume_cb
 ret0
volume_cb: pro
 call gtk_range_get_value
 cmp dword ptr [rip+muted],0
 je .set
 pxor xmm0,xmm0
.set: mov rdi,[rip+player]
 ptr rsi,volprop
 xor edx,edx
 mov eax,1
 call g_object_set
 ret0
# timer: poll nonblocking bus and latest decoded sample; query seek bar.
tick: pro
 push rbx
 sub rsp,8
 mov rdi,[rip+bus]
 mov esi,3
 call gst_bus_pop_filtered
 test rax,rax
 jz .frame
 mov rbx,rax
 # GstMessage.type is at offset 64 on AMD64 (verified with runtime layout).
 cmp dword ptr [rbx+64],2
 je .err
 cmp dword ptr [rbx+64],1
 jne .unref
 cmp dword ptr [rip+test],0
 jne .testend
 cmp dword ptr [rip+looping],0
 je .end
 xor edx,edx
 call seek_to
 jmp .unref
.end: mov dword ptr [rip+playing_flag],0
 mov rdi,[rip+player]
 mov esi,2
 call gst_element_set_state
 ptr rdi,ended
 call setstatus
 jmp .unref
.err: ptr rdi,error
 call setstatus
 mov dword ptr [rip+playing_flag],0
 cmp dword ptr [rip+test],0
 je .unref
 mov dword ptr [rip+exitcode],1
 call gtk_main_quit
 jmp .unref
.testend: ptr rdi,testdone
 call puts
 call gtk_main_quit
.unref: mov rdi,rbx
 call gst_mini_object_unref
.frame:
 mov rdi,[rip+sink]
 xor esi,esi
 call gst_app_sink_try_pull_sample
 test rax,rax
 jz .query
 mov rbx,rax
 mov rdi,[rip+sample]
 test rdi,rdi
 jz .new
 call gst_mini_object_unref
.new: mov [rip+sample],rbx
 cmp dword ptr [rip+seen],0
 jne .redraw
 mov dword ptr [rip+seen],1
 cmp dword ptr [rip+test],0
 je .redraw
 ptr rdi,firstframe
 call puts
.redraw: mov rdi,[rip+canvas]
 call gtk_widget_queue_draw
.query: mov rdi,[rip+player]
 mov esi,3
 ptr rdx,position
 call gst_element_query_position
 mov rdi,[rip+player]
 mov esi,3
 ptr rdx,duration
 call gst_element_query_duration
 cmp qword ptr [rip+duration],0
 jle .done
 mov dword ptr [rip+updating],1
 cvtsi2sd xmm0,qword ptr [rip+position]
 cvtsi2sd xmm1,qword ptr [rip+duration]
 divsd xmm0,xmm1
 mulsd xmm0,[rip+hundred]
 mov rdi,[rip+seek]
 call gtk_range_set_value
 mov dword ptr [rip+updating],0
.done: mov eax,1
 add rsp,8
 pop rbx
 leave
 ret
# GTK drawing area: map BGRx buffer and render as Cairo RGB24 (little-endian).
# local stack: map info 104 bytes; width,height, widget w/h, buffer and surface.
draw: pro
 push rbx
 push r12
 push r13
 push r14
 sub rsp,160
 mov r12,rdi
 mov r13,rsi
 mov rdi,r13
 pxor xmm0,xmm0
 pxor xmm1,xmm1
 pxor xmm2,xmm2
 call cairo_set_source_rgb
 mov rdi,r13
 call cairo_paint
 mov rbx,[rip+sample]
 test rbx,rbx
 jz .idle
 mov rdi,rbx
 call gst_sample_get_caps
 mov rdi,rax
 xor esi,esi
 call gst_caps_get_structure
 mov r14,rax
 mov rdi,rax
 ptr rsi,widthstr
 lea rdx,[rsp+112]
 call gst_structure_get_int
 test eax,eax
 jz .drawout
 mov rdi,r14
 ptr rsi,heightstr
 lea rdx,[rsp+116]
 call gst_structure_get_int
 test eax,eax
 jz .drawout
 mov rdi,rbx
 call gst_sample_get_buffer
 mov [rsp+136],rax
 mov rdi,rax
 mov rsi,rsp
 mov edx,1
 call gst_buffer_map
 test eax,eax
 jz .drawout
 mov eax,[rsp+112]
 mov ecx,[rsp+116]
 test eax,eax
 jle .unmap
 test ecx,ecx
 jle .unmap
 # For BGRx packed rows, size must cover width*4*height.
 mov r8d,eax
 shl r8d,2
 mov eax,r8d
 mul rcx
 cmp rax,[rsp+24]
 ja .unmap
 mov rdi,[rsp+16]
 mov esi,1
 mov edx,[rsp+112]
 call cairo_image_surface_create_for_data
 mov [rsp+144],rax
 mov rdi,r12
 call gtk_widget_get_allocated_width
 mov [rsp+120],eax
 mov rdi,r12
 call gtk_widget_get_allocated_height
 mov [rsp+124],eax
 cvtsi2sd xmm0,dword ptr [rsp+120]
 cvtsi2sd xmm1,dword ptr [rsp+112]
 divsd xmm0,xmm1
 cvtsi2sd xmm1,dword ptr [rsp+124]
 cvtsi2sd xmm2,dword ptr [rsp+116]
 divsd xmm1,xmm2
 minsd xmm0,xmm1
 movsd [rsp+152],xmm0
 mov rdi,r13
 call cairo_save
 cvtsi2sd xmm0,dword ptr [rsp+112]
 mulsd xmm0,[rsp+152]
 cvtsi2sd xmm2,dword ptr [rsp+120]
 subsd xmm2,xmm0
 movsd xmm0,xmm2
 cvtsi2sd xmm1,dword ptr [rsp+116]
 mulsd xmm1,[rsp+152]
 cvtsi2sd xmm2,dword ptr [rsp+124]
 subsd xmm2,xmm1
 movsd xmm1,xmm2
 mov eax,2
 cvtsi2sd xmm2,eax
 divsd xmm0,xmm2
 divsd xmm1,xmm2
 mov rdi,r13
 call cairo_translate
 movsd xmm0,[rsp+152]
 movapd xmm1,xmm0
 mov rdi,r13
 call cairo_scale
 mov rdi,r13
 mov rsi,[rsp+144]
 pxor xmm0,xmm0
 pxor xmm1,xmm1
 call cairo_set_source_surface
 mov rdi,r13
 call cairo_paint
 mov rdi,r13
 call cairo_restore
 mov rdi,[rsp+144]
 call cairo_surface_destroy
.unmap: mov rdi,[rsp+136]
 mov rsi,rsp
 call gst_buffer_unmap
jmp .drawout
.idle:
 mov rdi,r13
 movsd xmm0,[rip+gold_r]
 movsd xmm1,[rip+gold_g]
 movsd xmm2,[rip+gold_b]
 call cairo_set_source_rgb
 mov rdi,r13
 ptr rsi,idle_font
 xor edx,edx
 mov ecx,1
 call cairo_select_font_face
 mov rdi,r13
 movsd xmm0,[rip+font_big]
 call cairo_set_font_size
 mov rdi,r13
 movsd xmm0,[rip+idle_x]
 movsd xmm1,[rip+idle_y]
 call cairo_move_to
 mov rdi,r13
 ptr rsi,idle_title
 call cairo_show_text
 mov rdi,r13
 movsd xmm0,[rip+font_small]
 call cairo_set_font_size
 mov rdi,r13
 movsd xmm0,[rip+idle_x]
 movsd xmm1,[rip+idle_y2]
 call cairo_move_to
 mov rdi,r13
 ptr rsi,idle_sub
 call cairo_show_text
.drawout: add rsp,160
 pop r14
 pop r13
 pop r12
 pop rbx
 ret0
.section .note.GNU-stack,"",@progbits
