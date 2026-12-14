.intel_syntax noprefix
# DK MIKRO 0.4.0. All application logic is x86-64 assembly.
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
.macro button name, fn, wide=0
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
 mov edx, \wide
 mov ecx, \wide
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
str title, "DK MIKRO"
str idle_title, "INSERT MEDIA"
str idle_font, "monospace"
str ready, ""
str playing, ""
str paused, ""
str stopped, ""
str ended, ""
str error, "PLAYBACK ERROR - check system codecs or file"
str openlbl, "OPEN"
str playlbl, "▶"
str pauselbl, "Ⅱ"
str firstlbl, "|◀"
str lastlbl, "▶|"
str stoplbl, "■"
str backlbl, "◀◀"
str nextlbl, "▶▶"
str fulllbl, "⛶"
str emptylbl, ""
str mutetip, "Mute / unmute"
str looptip, "Repeat / loop"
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
str soundflag, "--startup-test"
str soundpipe, "appsrc name=cart format=time caps=audio/x-raw,format=S16LE,rate=16000,channels=1,layout=interleaved ! audioconvert ! audioresample ! autoaudiosink"
str soundtestpipe, "appsrc name=cart format=time caps=audio/x-raw,format=S16LE,rate=16000,channels=1,layout=interleaved ! fakesink sync=true"
str cartname, "cart"
str soundok, "DK MIKRO: cartridge sound reached EOS"
str soundbad, "DK MIKRO: cartridge sound unavailable"
str casingname, "cartridge"
str transportname, "transport"
str playname, "playkey"
str bezelname, "bezel"
str clockname, "clock"
str initialtime, "00:00"
str timeformat, "%02ld:%02ld"
str noinit, "DK MIKRO: GTK display or GStreamer unavailable"
str firstframe, "DK MIKRO: decoded video frame"
str testdone, "DK MIKRO: reached end of media"
str css, "window {background:#17251a;color:#e7ce83;} button {background-image:none;background-color:#334d2a;color:#f4dc91;border:1px solid #b59b4e;border-radius:0;padding:5px;} button:hover {background-color:#526f36;} #cartridge {background:#b9ad83;padding:10px;} #cartridge button {background:#26362a;color:#f3e4ab;border:1px solid #455640;min-height:20px;min-width:26px;font-family:monospace;font-size:15px;padding:3px;} #cartridge button:hover {background:#4d6938;} #cartridge #playkey {background:#51743b;border:1px solid #34482b;} #cartridge label {font-family:monospace;color:#253327;font-size:11px;} #cartridge button label {color:#f3e4ab;font-size:15px;font-weight:bold;} #cartridge #clock label {color:#283126;} #bezel {border:5px solid #343c31;background:#111111;} #cartridge scale {padding:0;min-height:10px;} #cartridge scale trough {background:#716f58;border-radius:0;min-height:4px;} #cartridge scale highlight {background:#50703a;} #cartridge scale slider {background:#52743c;border:1px solid #34482b;border-radius:0;min-width:9px;min-height:9px;}"

.align 2
speaker_bits: .word 0x40,0x60,0x870,0x1078,0x225f,0x245f,0x245f,0x225f,0x1078,0x870,0x60,0x40
muted_bits: .word 0x40,0x60,0x70,0x2278,0x145f,0x85f,0x85f,0x145f,0x2278,0x70,0x60,0x40
repeat_bits: .word 0x400,0x800,0x1ff8,0x804,0x404,0x4,0x2000,0x2020,0x2010,0x1ff8,0x10,0x20
.align 8
zero: .double 0.0
one: .double 1.0
hundred: .double 100.0
step: .double 0.1
billion: .double 1000000000.0
icon_r: .double 0.95
icon_g: .double 0.89
icon_b: .double 0.67
gold_r: .double 0.85
gold_g: .double 0.72
gold_b: .double 0.35
font_big: .double 32.0
font_small: .double 14.0
idle_x: .double 24.0
idle_y: .double 70.0
idle_y2: .double 100.0
half: .double 0.5
idle_fontsize: .double 16.0
line_half: .double 72.0
line_width: .double 144.0
line_height: .double 3.0
line_offset: .double 26.0
accent_r: .double 0.30
accent_g: .double 0.46
accent_b: .double 0.22
.section .bss
.align 8
win: .skip 8
bar: .skip 8
root: .skip 8
canvas: .skip 8
status: .skip 8
play_button: .skip 8
elapsed: .skip 8
total: .skip 8
clockrow: .skip 8
sound_pipeline: .skip 8
sound_bus: .skip 8
sound_test: .skip 4
.align 8
clockbuf: .skip 32
soundpcm: .skip 17280
seek: .skip 8
volume_icon: .skip 8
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
 ptr rsi,soundflag
 call strcmp
 test eax,eax
 jne .checktest
 mov dword ptr [rip+sound_test],1
 jmp .init
.checktest:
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
 xor esi,esi
 call gtk_container_set_border_width
 mov rdi,[rip+root]
 ptr rsi,casingname
 call gtk_widget_set_name
 xor edi,edi
 call gtk_frame_new
 mov rbx,rax
 mov rdi,rax
 ptr rsi,bezelname
 call gtk_widget_set_name
 mov rdi,[rip+root]
 mov rsi,rbx
 mov edx,1
 mov ecx,1
 xor r8d,r8d
 call gtk_box_pack_start
 call gtk_drawing_area_new
 mov [rip+canvas],rax
 mov rdi,rbx
 mov rsi,rax
 call gtk_container_add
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
 mov rdi,[rip+seek]
 call inset_scale
 connect seek,changed,seek_cb
 xor edi,edi
 xor esi,esi
 call gtk_box_new
 mov [rip+clockrow],rax
 mov rdi,rax
 ptr rsi,clockname
 call gtk_widget_set_name
 mov rdi,[rip+root]
 mov rsi,[rip+clockrow]
 xor edx,edx
 xor ecx,ecx
 xor r8d,r8d
 call gtk_box_pack_start
 ptr rdi,initialtime
 call gtk_label_new
 mov [rip+elapsed],rax
 mov rsi,rax
 mov rdi,[rip+clockrow]
 xor edx,edx
 xor ecx,ecx
 xor r8d,r8d
 call gtk_box_pack_start
 ptr rdi,initialtime
 call gtk_label_new
 mov [rip+total],rax
 mov rsi,rax
 mov rdi,[rip+clockrow]
 xor edx,edx
 xor ecx,ecx
 xor r8d,r8d
 call gtk_box_pack_end
 xor edi,edi
 mov esi,4
 call gtk_box_new
 mov [rip+bar],rax
 mov rdi,rax
 mov esi,1
 call gtk_box_set_homogeneous
 mov rdi,[rip+root]
 mov rsi,[rip+bar]
 xor edx,edx
 xor ecx,ecx
 xor r8d,r8d
 call gtk_box_pack_start
 button firstlbl,first_cb,1
 button backlbl,back_cb,1
 button playlbl,play_cb,1
 mov [rip+play_button],rbx
 mov rdi,rbx
 ptr rsi,playname
 call gtk_widget_set_name
 button stoplbl,stop_cb,1
 button nextlbl,next_cb,1
 button lastlbl,last_cb,1
 xor edi,edi
 mov esi,4
 call gtk_box_new
 mov [rip+bar],rax
 mov rdi,[rip+root]
 mov rsi,rax
 xor edx,edx
 xor ecx,ecx
 xor r8d,r8d
 call gtk_box_pack_start
 button emptylbl,mute_cb
 mov rdi,rbx
 ptr rsi,speaker_bits
 ptr rdx,mutetip
 call make_icon
 mov [rip+volume_icon],rax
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
 mov rdi,[rip+volume]
 mov esi,86
 mov edx,-1
 call gtk_widget_set_size_request
 mov rdi,[rip+volume]
 call inset_scale
 mov rdi,[rip+bar]
 mov rsi,[rip+volume]
 xor edx,edx
 xor ecx,ecx
 xor r8d,r8d
 call gtk_box_pack_start
 connect volume,changed,volume_cb
 # Flexible spacer keeps volume left and the remaining controls right.
 xor edi,edi
 xor esi,esi
 call gtk_box_new
 mov rsi,rax
 mov rdi,[rip+bar]
 mov edx,1
 mov ecx,1
 xor r8d,r8d
 call gtk_box_pack_start
 button emptylbl,loop_cb
 mov rdi,rbx
 ptr rsi,repeat_bits
 ptr rdx,looptip
 call make_icon
 button fulllbl,full_cb
 button openlbl,open_cb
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
 ptr rdi,ready
 call setstatus
 cmp dword ptr [rip+test],0
 jne .nostartup
 call startup_sound
.nostartup:
 mov edi,30
 ptr rsi,tick
 xor edx,edx
 call g_timeout_add
 mov rdi,[rip+argpath]
 test rdi,rdi
 jz .run
 call load
.run: call gtk_main
 call sound_cleanup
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
setstatus: pro
 push rbx
 sub rsp,8
 mov rbx,rdi
 mov rsi,rdi
 mov rdi,[rip+status]
 call gtk_label_set_text
 xor esi,esi
 cmp byte ptr [rbx],0
 setne sil
 mov rdi,[rip+status]
 call gtk_widget_set_visible
 mov rdi,[rip+play_button]
 ptr rsi,playlbl
 cmp dword ptr [rip+playing_flag],0
 je .seticon
 ptr rsi,pauselbl
.seticon: call gtk_button_set_label
 add rsp,8
 pop rbx
 leave
 ret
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
first_cb: pro
 xor edx,edx
 call seek_to
 ret0
last_cb: pro
 mov rdx,[rip+duration]
 call seek_to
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
 mov rdi,[rip+volume_icon]
 call gtk_widget_queue_draw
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
 call sound_poll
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
 mov rdi,[rip+elapsed]
 mov rsi,[rip+position]
 call setclock
 mov rdi,[rip+total]
 mov rsi,[rip+duration]
 call setclock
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
 movsd xmm0,[rip+idle_fontsize]
 call cairo_set_font_size
 mov rdi,r13
 ptr rsi,idle_title
 mov rdx,rsp
 call cairo_text_extents
 mov rdi,r12
 call gtk_widget_get_allocated_width
 cvtsi2sd xmm0,eax
 subsd xmm0,[rsp+16]
 mulsd xmm0,[rip+half]
 subsd xmm0,[rsp]
 movsd [rsp+56],xmm0
 mov rdi,r12
 call gtk_widget_get_allocated_height
 cvtsi2sd xmm1,eax
 subsd xmm1,[rsp+24]
 mulsd xmm1,[rip+half]
 subsd xmm1,[rsp+8]
 movsd xmm0,[rsp+56]
 mov rdi,r13
 call cairo_move_to
 mov rdi,r13
 ptr rsi,idle_title
 call cairo_show_text
 mov rdi,r13
 movsd xmm0,[rip+accent_r]
 movsd xmm1,[rip+accent_g]
 movsd xmm2,[rip+accent_b]
 call cairo_set_source_rgb
 mov rdi,r12
 call gtk_widget_get_allocated_width
 cvtsi2sd xmm0,eax
 mulsd xmm0,[rip+half]
 subsd xmm0,[rip+line_half]
 movsd [rsp+56],xmm0
 mov rdi,r12
 call gtk_widget_get_allocated_height
 cvtsi2sd xmm1,eax
 mulsd xmm1,[rip+half]
 movsd [rsp+64],xmm1
 subsd xmm1,[rip+line_offset]
 movsd xmm0,[rsp+56]
 movsd xmm2,[rip+line_width]
 movsd xmm3,[rip+line_height]
 mov rdi,r13
 call cairo_rectangle
 movsd xmm1,[rsp+64]
 addsd xmm1,[rip+line_offset]
 movsd xmm0,[rsp+56]
 movsd xmm2,[rip+line_width]
 movsd xmm3,[rip+line_height]
 mov rdi,r13
 call cairo_rectangle
 mov rdi,r13
 call cairo_fill
.drawout: add rsp,160
 pop r14
 pop r13
 pop r12
 pop rbx
 ret0
# Format elapsed/duration in whole minutes and seconds.
setclock: pro
 push rbx
 sub rsp,8
 mov rbx,rdi
 mov rax,rsi
 test rax,rax
 jns .timeok
 xor eax,eax
.timeok: xor edx,edx
 mov ecx,1000000000
 div rcx
 xor edx,edx
 mov ecx,60
 div rcx
 mov r8,rdx
 mov rcx,rax
 ptr rdi,clockbuf
 mov esi,32
 ptr rdx,timeformat
 xor eax,eax
 call snprintf
 mov rdi,rbx
 ptr rsi,clockbuf
 call gtk_label_set_text
 add rsp,8
 pop rbx
 leave
 ret

# Generate 540 ms of mechanical cartridge movement. No recorded asset.
# xorshift noise with a low-pass scrape and short decaying impact bursts.
startup_sound: pro
 push rbx
 push r12
 push r13
 push r14
 ptr rdi,soundpipe
 cmp dword ptr [rip+sound_test],0
 je .makepipe
 ptr rdi,soundtestpipe
.makepipe: xor esi,esi
 call gst_parse_launch
 test rax,rax
 jz .soundfail
 mov [rip+sound_pipeline],rax
 mov rdi,rax
 call gst_element_get_bus
 mov [rip+sound_bus],rax
 mov rdi,[rip+sound_pipeline]
 ptr rsi,cartname
 call gst_bin_get_by_name
 test rax,rax
 jz .soundfail
 mov r12,rax
 ptr r14,soundpcm
 xor ecx,ecx
 mov r8d,0x713da25b
 xor r9d,r9d
.synth:
 mov eax,r8d
 shl eax,13
 xor r8d,eax
 mov eax,r8d
 shr eax,17
 xor r8d,eax
 mov eax,r8d
 shl eax,5
 xor r8d,eax
 mov eax,r8d
 sar eax,16
 mov edx,eax
 sub eax,r9d
 sar eax,3
 add r9d,eax
 xor eax,eax
 cmp ecx,2400
 jae .knock
 # Sliding plastic: triangular envelope on filtered noise.
 mov eax,ecx
 cmp eax,1200
 jbe .slideamp
 mov eax,2400
 sub eax,ecx
.slideamp: imul eax,r9d
 sar eax,12
 jmp .sample
.knock: cmp ecx,3040
 jae .lock
 mov eax,3040
 sub eax,ecx
 imul eax,edx
 sar eax,11
 jmp .sample
.lock: cmp ecx,3800
 jb .silence
 cmp ecx,5200
 jae .click
 mov eax,5200
 sub eax,ecx
 imul eax,r9d
 sar eax,10
 # Additional low square-wave impact, rapidly decaying.
 mov esi,5200
 sub esi,ecx
 test ecx,64
 jz .lowpos
 neg esi
.lowpos: shl esi,1
 add eax,esi
 jmp .sample
.click: cmp ecx,6600
 jb .silence
 cmp ecx,6850
 jae .silence
 mov eax,6850
 sub eax,ecx
 imul eax,edx
 sar eax,9
 jmp .sample
.silence: xor eax,eax
.sample: mov [r14+rcx*2],ax
 inc ecx
 cmp ecx,8640
 jb .synth
 xor edi,edi
 mov esi,17280
 xor edx,edx
 call gst_buffer_new_allocate
 test rax,rax
 jz .srcfail
 mov r13,rax
 mov rdi,rax
 xor esi,esi
 mov rdx,r14
 mov ecx,17280
 call gst_buffer_fill
 mov rdi,[rip+sound_pipeline]
 mov esi,4
 call gst_element_set_state
 mov rdi,r12
 mov rsi,r13
 call gst_app_src_push_buffer
 test eax,eax
 jne .srcfail
 mov rdi,r12
 call gst_app_src_end_of_stream
 test eax,eax
 jne .srcfail
 mov rdi,r12
 call gst_object_unref
 jmp .soundout
.srcfail: mov rdi,r12
 call gst_object_unref
.soundfail: call sound_cleanup
 ptr rdi,soundbad
 call puts
 cmp dword ptr [rip+sound_test],0
 je .soundout
 mov dword ptr [rip+exitcode],1
.soundout: pop r14
 pop r13
 pop r12
 pop rbx
 leave
 ret
sound_poll: pro
 push rbx
 sub rsp,8
 mov rdi,[rip+sound_bus]
 test rdi,rdi
 jz .nopipe
 mov esi,3
 call gst_bus_pop_filtered
 test rax,rax
 jz .pollout
 mov rbx,rax
 cmp dword ptr [rbx+64],1
 jne .pollerr
 ptr rdi,soundok
 jmp .pollmsg
.pollerr: ptr rdi,soundbad
 cmp dword ptr [rip+sound_test],0
 je .pollmsg
 mov dword ptr [rip+exitcode],1
.pollmsg: call puts
 mov rdi,rbx
 call gst_mini_object_unref
 call sound_cleanup
.nopipe: cmp dword ptr [rip+sound_test],0
 je .pollout
 call gtk_main_quit
.pollout: add rsp,8
 pop rbx
 leave
 ret
sound_cleanup: pro
 mov rdi,[rip+sound_pipeline]
 test rdi,rdi
 jz .cleanbus
 mov esi,1
 call gst_element_set_state
 mov rdi,[rip+sound_pipeline]
 call gst_object_unref
 mov qword ptr [rip+sound_pipeline],0
.cleanbus: mov rdi,[rip+sound_bus]
 test rdi,rdi
 jz .cleanout
 call gst_object_unref
 mov qword ptr [rip+sound_bus],0
.cleanout: ret0
# Give slider handles a physical inset from the aligned control edges.
inset_scale: pro
 push rbx
 sub rsp,8
 mov rbx,rdi
 mov esi,9
 call gtk_widget_set_margin_start
 mov rdi,rbx
 mov esi,9
 call gtk_widget_set_margin_end
 add rsp,8
 pop rbx
 leave
 ret
# rdi=button, rsi=12-row icon bitmap, rdx=tooltip. Return drawing area.
make_icon: pro
 push rbx
 push r12
 push r13
 push r14
 mov rbx,rdi
 mov r12,rsi
 mov r13,rdx
 call gtk_drawing_area_new
 mov r14,rax
 mov rdi,rax
 mov esi,20
 mov edx,16
 call gtk_widget_set_size_request
 mov rdi,r14
 ptr rsi,drawsig
 ptr rdx,draw_icon
 mov rcx,r12
 xor r8d,r8d
 xor r9d,r9d
 call g_signal_connect_data
 mov rdi,rbx
 mov rsi,r14
 call gtk_button_set_image
 mov rdi,rbx
 mov esi,1
 call gtk_button_set_always_show_image
 mov rdi,rbx
 mov rsi,r13
 call gtk_widget_set_tooltip_text
 mov rax,r14
 pop r14
 pop r13
 pop r12
 pop rbx
 leave
 ret
# Draw a small pixel icon using Cairo; no font glyphs or external assets.
draw_icon: pro
 push rbx
 push r12
 push r13
 push r14
 push r15
 sub rsp,24
 mov r12,rdi
 mov r13,rsi
 mov r14,rdx
 ptr rax,speaker_bits
 cmp r14,rax
 jne .icon_color
 cmp dword ptr [rip+muted],0
 je .icon_color
 ptr r14,muted_bits
.icon_color:
 mov rdi,r13
 movsd xmm0,[rip+icon_r]
 movsd xmm1,[rip+icon_g]
 movsd xmm2,[rip+icon_b]
 call cairo_set_source_rgb
 mov rdi,r12
 call gtk_widget_get_allocated_width
 sub eax,16
 sar eax,1
 mov [rsp],eax
 mov rdi,r12
 call gtk_widget_get_allocated_height
 sub eax,12
 sar eax,1
 mov [rsp+4],eax
 xor r15d,r15d
.icon_row:
 xor ebx,ebx
.icon_col:
 movzx eax,word ptr [r14+r15*2]
 bt eax,ebx
 jnc .icon_next
 mov eax,ebx
 add eax,[rsp]
 cvtsi2sd xmm0,eax
 mov eax,r15d
 add eax,[rsp+4]
 cvtsi2sd xmm1,eax
 movsd xmm2,[rip+one]
 movapd xmm3,xmm2
 mov rdi,r13
 call cairo_rectangle
.icon_next:
 inc ebx
 cmp ebx,16
 jb .icon_col
 inc r15d
 cmp r15d,12
 jb .icon_row
 mov rdi,r13
 call cairo_fill
 add rsp,24
 pop r15
 pop r14
 pop r13
 pop r12
 pop rbx
 ret0
.section .note.GNU-stack,"",@progbits
