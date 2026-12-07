module RegisterFile__a769b4643274970f (
	clk,
	raddr,
	rdata,
	reset,
	waddr,
	wdata,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [3:0] raddr;
	output reg [18:0] rdata;
	input wire [0:0] reset;
	input wire [3:0] waddr;
	input wire [18:0] wdata;
	input wire [0:0] wen;
	localparam [0:0] __const__rd_ports_at_up_rf_read = 1'd1;
	localparam [0:0] __const__wr_ports_at_up_rf_write = 1'd1;
	reg [18:0] regs [0:15];
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_rf_read
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__rd_ports_at_up_rf_read; i = i + 1'd1)
				rdata[sv2v_cast_1(i) * 19+:19] = regs[raddr[sv2v_cast_1(i) * 4+:4]];
		end
	end
	always @(posedge clk) begin : up_rf_write
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__wr_ports_at_up_rf_write; i = i + 1'd1)
				if (wen[sv2v_cast_1(i)+:1])
					regs[waddr[sv2v_cast_1(i) * 4+:4]] <= wdata[sv2v_cast_1(i) * 19+:19];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module ConstQueueDynamicRTL__74d089d6856f632e (
	clear,
	clk,
	ctrl_proceed,
	reset,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	send_const__msg,
	send_const__rdy,
	send_const__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [0:0] ctrl_proceed;
	input wire [0:0] reset;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	output wire [18:0] send_const__msg;
	input wire [0:0] send_const__rdy;
	output reg [0:0] send_const__val;
	localparam [4:0] __const__const_mem_size_at_load_const = 5'd16;
	localparam [4:0] __const__const_mem_size_at_update_wr_cur = 5'd16;
	reg [3:0] rd_cur;
	reg [4:0] wr_cur;
	wire [0:0] reg_file__clk;
	wire [3:0] reg_file__raddr;
	wire [18:0] reg_file__rdata;
	wire [0:0] reg_file__reset;
	reg [3:0] reg_file__waddr;
	reg [18:0] reg_file__wdata;
	reg [0:0] reg_file__wen;
	RegisterFile__a769b4643274970f reg_file(
		.clk(reg_file__clk),
		.raddr(reg_file__raddr),
		.rdata(reg_file__rdata),
		.reset(reg_file__reset),
		.waddr(reg_file__waddr),
		.wdata(reg_file__wdata),
		.wen(reg_file__wen)
	);
	reg [0:0] __tmpvar__load_const_not_full;
	reg [0:0] __tmpvar__update_wr_cur_not_full;
	function automatic [3:0] sv2v_cast_4;
		input reg [3:0] inp;
		sv2v_cast_4 = inp;
	endfunction
	always @(*) begin : load_const
		if (_sv2v_0)
			;
		reg_file__waddr[1'd0 * 4+:4] = 4'd0;
		reg_file__wdata[1'd0 * 19+:19] = 19'h00000;
		reg_file__wen[1'd0+:1] = 1'd0;
		__tmpvar__load_const_not_full = wr_cur < __const__const_mem_size_at_load_const;
		recv_const__rdy = __tmpvar__load_const_not_full;
		if (recv_const__val & __tmpvar__load_const_not_full) begin
			reg_file__waddr[1'd0 * 4+:4] = sv2v_cast_4(wr_cur);
			reg_file__wdata[1'd0 * 19+:19] = recv_const__msg;
			reg_file__wen[1'd0+:1] = 1'd1;
		end
	end
	always @(*) begin : update_send_val
		if (_sv2v_0)
			;
		if ({1'b0, rd_cur} < wr_cur)
			send_const__val = 1'd1;
		else
			send_const__val = 1'd0;
	end
	always @(posedge clk) begin : update_rd_cur
		if (reset | clear)
			rd_cur <= 4'd0;
		else if (send_const__rdy & ctrl_proceed) begin
			if ({1'b0, rd_cur} < (wr_cur - 5'd1))
				rd_cur <= rd_cur + 4'd1;
			else
				rd_cur <= 4'd0;
		end
	end
	always @(posedge clk) begin : update_wr_cur
		__tmpvar__update_wr_cur_not_full = wr_cur < __const__const_mem_size_at_update_wr_cur;
		if (reset | clear)
			wr_cur <= 5'd0;
		else if (recv_const__val & __tmpvar__update_wr_cur_not_full)
			wr_cur <= wr_cur + 5'd1;
	end
	assign reg_file__clk = clk;
	assign reg_file__reset = reset;
	assign send_const__msg = reg_file__rdata[0+:19];
	assign reg_file__raddr[0+:4] = rd_cur;
	initial _sv2v_0 = 0;
endmodule
module NormalQueueCtrlRTL__num_entries_2 (
	clk,
	count,
	raddr,
	recv_rdy,
	recv_val,
	reset,
	send_rdy,
	send_val,
	waddr,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	output reg [1:0] count;
	output wire [0:0] raddr;
	output reg [0:0] recv_rdy;
	input wire [0:0] recv_val;
	input wire [0:0] reset;
	input wire [0:0] send_rdy;
	output reg [0:0] send_val;
	output wire [0:0] waddr;
	output wire [0:0] wen;
	localparam [1:0] __const__num_entries_at__lambda__s_ctrl_mem_recv_from_element_queue_ctrl_recv_rdy = 2'd2;
	localparam [1:0] __const__num_entries_at_up_reg = 2'd2;
	reg [0:0] head;
	reg [0:0] recv_xfer;
	reg [0:0] send_xfer;
	reg [0:0] tail;
	always @(*) begin : _lambda__s_ctrl_mem_recv_from_element_queue_ctrl_recv_rdy
		if (_sv2v_0)
			;
		recv_rdy = count < __const__num_entries_at__lambda__s_ctrl_mem_recv_from_element_queue_ctrl_recv_rdy;
	end
	always @(*) begin : _lambda__s_ctrl_mem_recv_from_element_queue_ctrl_recv_xfer
		if (_sv2v_0)
			;
		recv_xfer = recv_val & recv_rdy;
	end
	always @(*) begin : _lambda__s_ctrl_mem_recv_from_element_queue_ctrl_send_val
		if (_sv2v_0)
			;
		send_val = count > 2'd0;
	end
	always @(*) begin : _lambda__s_ctrl_mem_recv_from_element_queue_ctrl_send_xfer
		if (_sv2v_0)
			;
		send_xfer = send_val & send_rdy;
	end
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(posedge clk) begin : up_reg
		if (reset) begin
			head <= 1'd0;
			tail <= 1'd0;
			count <= 2'd0;
		end
		else begin
			if (recv_xfer)
				tail <= (tail < (sv2v_cast_1(__const__num_entries_at_up_reg) - 1'd1) ? tail + 1'd1 : 1'd0);
			if (send_xfer)
				head <= (head < (sv2v_cast_1(__const__num_entries_at_up_reg) - 1'd1) ? head + 1'd1 : 1'd0);
			if (recv_xfer & ~send_xfer)
				count <= count + 2'd1;
			else if (~recv_xfer & send_xfer)
				count <= count - 2'd1;
		end
	end
	assign wen = recv_xfer;
	assign waddr = tail;
	assign raddr = head;
	initial _sv2v_0 = 0;
endmodule
module RegisterFile__181b4f9a677c206f (
	clk,
	raddr,
	rdata,
	reset,
	waddr,
	wdata,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] raddr;
	output reg [179:0] rdata;
	input wire [0:0] reset;
	input wire [0:0] waddr;
	input wire [179:0] wdata;
	input wire [0:0] wen;
	localparam [0:0] __const__rd_ports_at_up_rf_read = 1'd1;
	localparam [0:0] __const__wr_ports_at_up_rf_write = 1'd1;
	reg [179:0] regs [0:1];
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_rf_read
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__rd_ports_at_up_rf_read; i = i + 1'd1)
				rdata[sv2v_cast_1(i) * 180+:180] = regs[raddr[sv2v_cast_1(i)+:1]];
		end
	end
	always @(posedge clk) begin : up_rf_write
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__wr_ports_at_up_rf_write; i = i + 1'd1)
				if (wen[sv2v_cast_1(i)+:1])
					regs[waddr[sv2v_cast_1(i)+:1]] <= wdata[sv2v_cast_1(i) * 180+:180];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module NormalQueueDpathRTL__8bffdfb30065a3a4 (
	clk,
	raddr,
	recv_msg,
	reset,
	send_msg,
	waddr,
	wen
);
	input wire [0:0] clk;
	input wire [0:0] raddr;
	input wire [179:0] recv_msg;
	input wire [0:0] reset;
	output wire [179:0] send_msg;
	input wire [0:0] waddr;
	input wire [0:0] wen;
	wire [0:0] rf__clk;
	wire [0:0] rf__raddr;
	wire [179:0] rf__rdata;
	wire [0:0] rf__reset;
	wire [0:0] rf__waddr;
	wire [179:0] rf__wdata;
	wire [0:0] rf__wen;
	RegisterFile__181b4f9a677c206f rf(
		.clk(rf__clk),
		.raddr(rf__raddr),
		.rdata(rf__rdata),
		.reset(rf__reset),
		.waddr(rf__waddr),
		.wdata(rf__wdata),
		.wen(rf__wen)
	);
	assign rf__clk = clk;
	assign rf__reset = reset;
	assign rf__raddr[0+:1] = raddr;
	assign send_msg = rf__rdata[0+:180];
	assign rf__wen[0+:1] = wen;
	assign rf__waddr[0+:1] = waddr;
	assign rf__wdata[0+:180] = recv_msg;
endmodule
module NormalQueueRTL__8bffdfb30065a3a4 (
	clk,
	count,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	output wire [1:0] count;
	input wire [0:0] reset;
	input wire [179:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [179:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] ctrl__clk;
	wire [1:0] ctrl__count;
	wire [0:0] ctrl__raddr;
	wire [0:0] ctrl__recv_rdy;
	wire [0:0] ctrl__recv_val;
	wire [0:0] ctrl__reset;
	wire [0:0] ctrl__send_rdy;
	wire [0:0] ctrl__send_val;
	wire [0:0] ctrl__waddr;
	wire [0:0] ctrl__wen;
	NormalQueueCtrlRTL__num_entries_2 ctrl(
		.clk(ctrl__clk),
		.count(ctrl__count),
		.raddr(ctrl__raddr),
		.recv_rdy(ctrl__recv_rdy),
		.recv_val(ctrl__recv_val),
		.reset(ctrl__reset),
		.send_rdy(ctrl__send_rdy),
		.send_val(ctrl__send_val),
		.waddr(ctrl__waddr),
		.wen(ctrl__wen)
	);
	wire [0:0] dpath__clk;
	wire [0:0] dpath__raddr;
	wire [179:0] dpath__recv_msg;
	wire [0:0] dpath__reset;
	wire [179:0] dpath__send_msg;
	wire [0:0] dpath__waddr;
	wire [0:0] dpath__wen;
	NormalQueueDpathRTL__8bffdfb30065a3a4 dpath(
		.clk(dpath__clk),
		.raddr(dpath__raddr),
		.recv_msg(dpath__recv_msg),
		.reset(dpath__reset),
		.send_msg(dpath__send_msg),
		.waddr(dpath__waddr),
		.wen(dpath__wen)
	);
	assign ctrl__clk = clk;
	assign ctrl__reset = reset;
	assign dpath__clk = clk;
	assign dpath__reset = reset;
	assign dpath__wen = ctrl__wen;
	assign dpath__waddr = ctrl__waddr;
	assign dpath__raddr = ctrl__raddr;
	assign ctrl__recv_val = recv__val;
	assign recv__rdy = ctrl__recv_rdy;
	assign dpath__recv_msg = recv__msg;
	assign send__val = ctrl__send_val;
	assign ctrl__send_rdy = send__rdy;
	assign send__msg = dpath__send_msg;
	assign count = ctrl__count;
endmodule
module RegisterFile__6baceaad8175944a (
	clk,
	raddr,
	rdata,
	reset,
	waddr,
	wdata,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] raddr;
	output reg [204:0] rdata;
	input wire [0:0] reset;
	input wire [0:0] waddr;
	input wire [204:0] wdata;
	input wire [0:0] wen;
	localparam [0:0] __const__rd_ports_at_up_rf_read = 1'd1;
	localparam [0:0] __const__wr_ports_at_up_rf_write = 1'd1;
	reg [204:0] regs [0:1];
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_rf_read
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__rd_ports_at_up_rf_read; i = i + 1'd1)
				rdata[sv2v_cast_1(i) * 205+:205] = regs[raddr[sv2v_cast_1(i)+:1]];
		end
	end
	always @(posedge clk) begin : up_rf_write
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__wr_ports_at_up_rf_write; i = i + 1'd1)
				if (wen[sv2v_cast_1(i)+:1])
					regs[waddr[sv2v_cast_1(i)+:1]] <= wdata[sv2v_cast_1(i) * 205+:205];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module NormalQueueDpathRTL__0a29fdf63eb28e40 (
	clk,
	raddr,
	recv_msg,
	reset,
	send_msg,
	waddr,
	wen
);
	input wire [0:0] clk;
	input wire [0:0] raddr;
	input wire [204:0] recv_msg;
	input wire [0:0] reset;
	output wire [204:0] send_msg;
	input wire [0:0] waddr;
	input wire [0:0] wen;
	wire [0:0] rf__clk;
	wire [0:0] rf__raddr;
	wire [204:0] rf__rdata;
	wire [0:0] rf__reset;
	wire [0:0] rf__waddr;
	wire [204:0] rf__wdata;
	wire [0:0] rf__wen;
	RegisterFile__6baceaad8175944a rf(
		.clk(rf__clk),
		.raddr(rf__raddr),
		.rdata(rf__rdata),
		.reset(rf__reset),
		.waddr(rf__waddr),
		.wdata(rf__wdata),
		.wen(rf__wen)
	);
	assign rf__clk = clk;
	assign rf__reset = reset;
	assign rf__raddr[0+:1] = raddr;
	assign send_msg = rf__rdata[0+:205];
	assign rf__wen[0+:1] = wen;
	assign rf__waddr[0+:1] = waddr;
	assign rf__wdata[0+:205] = recv_msg;
endmodule
module NormalQueueRTL__0a29fdf63eb28e40 (
	clk,
	count,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	output wire [1:0] count;
	input wire [0:0] reset;
	input wire [204:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [204:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] ctrl__clk;
	wire [1:0] ctrl__count;
	wire [0:0] ctrl__raddr;
	wire [0:0] ctrl__recv_rdy;
	wire [0:0] ctrl__recv_val;
	wire [0:0] ctrl__reset;
	wire [0:0] ctrl__send_rdy;
	wire [0:0] ctrl__send_val;
	wire [0:0] ctrl__waddr;
	wire [0:0] ctrl__wen;
	NormalQueueCtrlRTL__num_entries_2 ctrl(
		.clk(ctrl__clk),
		.count(ctrl__count),
		.raddr(ctrl__raddr),
		.recv_rdy(ctrl__recv_rdy),
		.recv_val(ctrl__recv_val),
		.reset(ctrl__reset),
		.send_rdy(ctrl__send_rdy),
		.send_val(ctrl__send_val),
		.waddr(ctrl__waddr),
		.wen(ctrl__wen)
	);
	wire [0:0] dpath__clk;
	wire [0:0] dpath__raddr;
	wire [204:0] dpath__recv_msg;
	wire [0:0] dpath__reset;
	wire [204:0] dpath__send_msg;
	wire [0:0] dpath__waddr;
	wire [0:0] dpath__wen;
	NormalQueueDpathRTL__0a29fdf63eb28e40 dpath(
		.clk(dpath__clk),
		.raddr(dpath__raddr),
		.recv_msg(dpath__recv_msg),
		.reset(dpath__reset),
		.send_msg(dpath__send_msg),
		.waddr(dpath__waddr),
		.wen(dpath__wen)
	);
	assign ctrl__clk = clk;
	assign ctrl__reset = reset;
	assign dpath__clk = clk;
	assign dpath__reset = reset;
	assign dpath__wen = ctrl__wen;
	assign dpath__waddr = ctrl__waddr;
	assign dpath__raddr = ctrl__raddr;
	assign ctrl__recv_val = recv__val;
	assign recv__rdy = ctrl__recv_rdy;
	assign dpath__recv_msg = recv__msg;
	assign send__val = ctrl__send_val;
	assign ctrl__send_rdy = send__rdy;
	assign send__msg = dpath__send_msg;
	assign count = ctrl__count;
endmodule
module RegisterFile__45864fee1f65a2c0 (
	clk,
	raddr,
	rdata,
	reset,
	waddr,
	wdata,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [3:0] raddr;
	output reg [142:0] rdata;
	input wire [0:0] reset;
	input wire [3:0] waddr;
	input wire [142:0] wdata;
	input wire [0:0] wen;
	localparam [0:0] __const__rd_ports_at_up_rf_read = 1'd1;
	localparam [0:0] __const__wr_ports_at_up_rf_write = 1'd1;
	reg [142:0] regs [0:15];
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_rf_read
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__rd_ports_at_up_rf_read; i = i + 1'd1)
				rdata[sv2v_cast_1(i) * 143+:143] = regs[raddr[sv2v_cast_1(i) * 4+:4]];
		end
	end
	always @(posedge clk) begin : up_rf_write
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__wr_ports_at_up_rf_write; i = i + 1'd1)
				if (wen[sv2v_cast_1(i)+:1])
					regs[waddr[sv2v_cast_1(i) * 4+:4]] <= wdata[sv2v_cast_1(i) * 143+:143];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module CtrlMemDynamicRTL__8a2d65fb454003f3 (
	cgra_id,
	clk,
	ctrl_addr_outport,
	prologue_count_outport_fu,
	prologue_count_outport_fu_crossbar,
	prologue_count_outport_routing_crossbar,
	reset,
	tile_id,
	recv_from_element__msg,
	recv_from_element__rdy,
	recv_from_element__val,
	recv_pkt_from_controller__msg,
	recv_pkt_from_controller__rdy,
	recv_pkt_from_controller__val,
	send_ctrl__msg,
	send_ctrl__rdy,
	send_ctrl__val,
	send_pkt_to_controller__msg,
	send_pkt_to_controller__rdy,
	send_pkt_to_controller__val,
	send_to_element__msg,
	send_to_element__rdy,
	send_to_element__val
);
	reg _sv2v_0;
	input wire [0:0] cgra_id;
	input wire [0:0] clk;
	output reg [3:0] ctrl_addr_outport;
	output reg [2:0] prologue_count_outport_fu;
	output reg [95:0] prologue_count_outport_fu_crossbar;
	output reg [575:0] prologue_count_outport_routing_crossbar;
	input wire [0:0] reset;
	input wire [4:0] tile_id;
	input wire [179:0] recv_from_element__msg;
	output wire [0:0] recv_from_element__rdy;
	input wire [0:0] recv_from_element__val;
	input wire [204:0] recv_pkt_from_controller__msg;
	output wire [0:0] recv_pkt_from_controller__rdy;
	input wire [0:0] recv_pkt_from_controller__val;
	output wire [142:0] send_ctrl__msg;
	input wire [0:0] send_ctrl__rdy;
	output reg [0:0] send_ctrl__val;
	output reg [204:0] send_pkt_to_controller__msg;
	input wire [0:0] send_pkt_to_controller__rdy;
	output reg [0:0] send_pkt_to_controller__val;
	output reg [179:0] send_to_element__msg;
	input wire [0:0] send_to_element__rdy;
	output reg [0:0] send_to_element__val;
	localparam [2:0] __const__num_fu_inports_at_update_msg = 3'd4;
	localparam [3:0] __const__num_routing_outports_at_update_msg = 4'd12;
	localparam [1:0] __const__CMD_CONFIG = 2'd3;
	localparam [4:0] __const__CMD_GLOBAL_REDUCE_ADD_RESPONSE = 5'd20;
	localparam [4:0] __const__CMD_GLOBAL_REDUCE_MUL_RESPONSE = 5'd21;
	localparam [4:0] __const__CMD_CONFIG_LOOP_LOWER = 5'd28;
	localparam [4:0] __const__CMD_CONFIG_LOOP_UPPER = 5'd29;
	localparam [4:0] __const__CMD_CONFIG_LOOP_STEP = 5'd30;
	localparam [4:0] __const__CMD_UPDATE_COUNTER_SHADOW_VALUE = 5'd26;
	localparam [4:0] __const__CMD_RESET_LEAF_COUNTER = 5'd27;
	localparam [2:0] __const__CMD_CONFIG_PROLOGUE_FU = 3'd4;
	localparam [2:0] __const__CMD_CONFIG_PROLOGUE_FU_CROSSBAR = 3'd5;
	localparam [2:0] __const__CMD_CONFIG_PROLOGUE_ROUTING_CROSSBAR = 3'd6;
	localparam [0:0] __const__CMD_LAUNCH = 1'd0;
	localparam [1:0] __const__CMD_TERMINATE = 2'd2;
	localparam [0:0] __const__CMD_PAUSE = 1'd1;
	localparam [4:0] __const__CMD_PRESERVE = 5'd22;
	localparam [3:0] __const__CMD_RESUME = 4'd15;
	localparam [2:0] __const__CMD_CONFIG_TOTAL_CTRL_COUNT = 3'd7;
	localparam [3:0] __const__CMD_CONFIG_COUNT_PER_ITER = 4'd8;
	localparam [3:0] __const__CMD_CONFIG_CTRL_LOWER_BOUND = 4'd9;
	localparam [4:0] __const__CMD_RECORD_PHI_ADDR = 5'd16;
	localparam [4:0] __const__CMD_CONFIG_STREAMING_LD_START_ADDR = 5'd23;
	localparam [4:0] __const__CMD_CONFIG_STREAMING_LD_STRIDE = 5'd24;
	localparam [4:0] __const__CMD_CONFIG_STREAMING_LD_END_ADDR = 5'd25;
	localparam [4:0] __const__num_tiles_at_update_send_pkt_to_controller = 5'd16;
	localparam [3:0] __const__CMD_COMPLETE = 4'd14;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [4:0] __const__ctrl_mem_size_at_update_raddr_and_fu_prologue = 5'd16;
	localparam [4:0] __const__ctrl_mem_size_at_update_prologue_outport = 5'd16;
	localparam [3:0] __const__num_routing_xbar_inports_at_update_prologue_outport = 4'd12;
	localparam [1:0] __const__num_fu_outports_at_update_prologue_outport = 2'd2;
	localparam [4:0] __const__ctrl_mem_size_at_update_prologue_reg = 5'd16;
	localparam [3:0] __const__num_routing_xbar_inports_at_update_prologue_reg = 4'd12;
	localparam [1:0] __const__num_fu_outports_at_update_prologue_reg = 2'd2;
	localparam [2:0] __const__ctrl_count_per_iter_at_update_ctrl_count_per_iter = 3'd4;
	localparam [2:0] __const__total_ctrl_steps_at_update_total_ctrl_steps = 3'd4;
	reg [3:0] ctrl_count_lower_bound;
	reg [2:0] ctrl_count_per_iter_val;
	reg [4:0] ctrl_count_upper_bound;
	reg [2:0] prologue_count_reg_fu [0:15];
	reg [2:0] prologue_count_reg_fu_crossbar [0:15][0:1];
	reg [2:0] prologue_count_reg_routing_crossbar [0:15][0:11];
	reg [0:0] sent_complete;
	reg [0:0] start_iterate_ctrl;
	reg [10:0] times;
	reg [10:0] total_ctrl_steps_val;
	wire [0:0] recv_from_element_queue__clk;
	wire [1:0] recv_from_element_queue__count;
	wire [0:0] recv_from_element_queue__reset;
	wire [179:0] recv_from_element_queue__recv__msg;
	wire [0:0] recv_from_element_queue__recv__rdy;
	wire [0:0] recv_from_element_queue__recv__val;
	wire [179:0] recv_from_element_queue__send__msg;
	reg [0:0] recv_from_element_queue__send__rdy;
	wire [0:0] recv_from_element_queue__send__val;
	NormalQueueRTL__8bffdfb30065a3a4 recv_from_element_queue(
		.clk(recv_from_element_queue__clk),
		.count(recv_from_element_queue__count),
		.reset(recv_from_element_queue__reset),
		.recv__msg(recv_from_element_queue__recv__msg),
		.recv__rdy(recv_from_element_queue__recv__rdy),
		.recv__val(recv_from_element_queue__recv__val),
		.send__msg(recv_from_element_queue__send__msg),
		.send__rdy(recv_from_element_queue__send__rdy),
		.send__val(recv_from_element_queue__send__val)
	);
	wire [0:0] recv_pkt_from_controller_queue__clk;
	wire [1:0] recv_pkt_from_controller_queue__count;
	wire [0:0] recv_pkt_from_controller_queue__reset;
	wire [204:0] recv_pkt_from_controller_queue__recv__msg;
	wire [0:0] recv_pkt_from_controller_queue__recv__rdy;
	wire [0:0] recv_pkt_from_controller_queue__recv__val;
	wire [204:0] recv_pkt_from_controller_queue__send__msg;
	reg [0:0] recv_pkt_from_controller_queue__send__rdy;
	wire [0:0] recv_pkt_from_controller_queue__send__val;
	NormalQueueRTL__0a29fdf63eb28e40 recv_pkt_from_controller_queue(
		.clk(recv_pkt_from_controller_queue__clk),
		.count(recv_pkt_from_controller_queue__count),
		.reset(recv_pkt_from_controller_queue__reset),
		.recv__msg(recv_pkt_from_controller_queue__recv__msg),
		.recv__rdy(recv_pkt_from_controller_queue__recv__rdy),
		.recv__val(recv_pkt_from_controller_queue__recv__val),
		.send__msg(recv_pkt_from_controller_queue__send__msg),
		.send__rdy(recv_pkt_from_controller_queue__send__rdy),
		.send__val(recv_pkt_from_controller_queue__send__val)
	);
	wire [0:0] reg_file__clk;
	reg [3:0] reg_file__raddr;
	wire [142:0] reg_file__rdata;
	wire [0:0] reg_file__reset;
	reg [3:0] reg_file__waddr;
	reg [142:0] reg_file__wdata;
	reg [0:0] reg_file__wen;
	RegisterFile__45864fee1f65a2c0 reg_file(
		.clk(reg_file__clk),
		.raddr(reg_file__raddr),
		.rdata(reg_file__rdata),
		.reset(reg_file__reset),
		.waddr(reg_file__waddr),
		.wdata(reg_file__wdata),
		.wen(reg_file__wen)
	);
	reg [3:0] __tmpvar__update_prologue_reg_temp_routing_crossbar_in;
	reg [1:0] __tmpvar__update_prologue_reg_temp_fu_crossbar_in;
	always @(*) begin : update_ctrl_addr_outport
		if (_sv2v_0)
			;
		ctrl_addr_outport = reg_file__raddr[1'd0 * 4+:4];
	end
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [3:0] sv2v_cast_4;
		input reg [3:0] inp;
		sv2v_cast_4 = inp;
	endfunction
	function automatic [5:0] sv2v_cast_6;
		input reg [5:0] inp;
		sv2v_cast_6 = inp;
	endfunction
	always @(*) begin : update_msg
		if (_sv2v_0)
			;
		recv_pkt_from_controller_queue__send__rdy = 1'd0;
		send_to_element__msg = 180'h000000000000000000000000000000000000000000000;
		send_to_element__val = 1'd0;
		reg_file__wen[1'd0+:1] = 1'd0;
		reg_file__waddr[1'd0 * 4+:4] = recv_pkt_from_controller_queue__send__msg[3-:4];
		reg_file__wdata[(1'd0 * 143) + 142-:7] = 7'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_fu_inports_at_update_msg; i = i + 1'd1)
				begin
					reg_file__wdata[(1'd0 * 143) + (124 + (sv2v_cast_2(i) * 3))+:3] = 3'd0;
					reg_file__wdata[(1'd0 * 143) + (40 + (sv2v_cast_2(i) * 2))+:2] = recv_pkt_from_controller_queue__send__msg[44 + (sv2v_cast_2(i) * 2)+:2];
					reg_file__wdata[(1'd0 * 143) + (24 + (sv2v_cast_2(i) * 4))+:4] = recv_pkt_from_controller_queue__send__msg[28 + (sv2v_cast_2(i) * 4)+:4];
					reg_file__wdata[(1'd0 * 143) + (16 + (sv2v_cast_2(i) * 2))+:2] = recv_pkt_from_controller_queue__send__msg[20 + (sv2v_cast_2(i) * 2)+:2];
					reg_file__wdata[(1'd0 * 143) + (0 + (sv2v_cast_2(i) * 4))+:4] = recv_pkt_from_controller_queue__send__msg[4 + (sv2v_cast_2(i) * 4)+:4];
				end
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_routing_outports_at_update_msg; i = i + 1'd1)
				begin
					reg_file__wdata[(1'd0 * 143) + (76 + (sv2v_cast_4(i) * 4))+:4] = 4'd0;
					reg_file__wdata[(1'd0 * 143) + (52 + (sv2v_cast_4(i) * 2))+:2] = 2'd0;
				end
		end
		reg_file__wdata[(1'd0 * 143) + 51-:3] = recv_pkt_from_controller_queue__send__msg[55-:3];
		reg_file__wdata[(1'd0 * 143) + 48] = 1'd0;
		if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG))) begin
			reg_file__wen[1'd0+:1] = 1'd1;
			reg_file__waddr[1'd0 * 4+:4] = recv_pkt_from_controller_queue__send__msg[3-:4];
			reg_file__wdata[(1'd0 * 143) + 142-:7] = recv_pkt_from_controller_queue__send__msg[146-:7];
			begin : sv2v_autoblock_3
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_fu_inports_at_update_msg; i = i + 1'd1)
					begin
						reg_file__wdata[(1'd0 * 143) + (124 + (sv2v_cast_2(i) * 3))+:3] = recv_pkt_from_controller_queue__send__msg[128 + (sv2v_cast_2(i) * 3)+:3];
						reg_file__wdata[(1'd0 * 143) + (40 + (sv2v_cast_2(i) * 2))+:2] = recv_pkt_from_controller_queue__send__msg[44 + (sv2v_cast_2(i) * 2)+:2];
						reg_file__wdata[(1'd0 * 143) + (24 + (sv2v_cast_2(i) * 4))+:4] = recv_pkt_from_controller_queue__send__msg[28 + (sv2v_cast_2(i) * 4)+:4];
						reg_file__wdata[(1'd0 * 143) + (16 + (sv2v_cast_2(i) * 2))+:2] = recv_pkt_from_controller_queue__send__msg[20 + (sv2v_cast_2(i) * 2)+:2];
						reg_file__wdata[(1'd0 * 143) + (0 + (sv2v_cast_2(i) * 4))+:4] = recv_pkt_from_controller_queue__send__msg[4 + (sv2v_cast_2(i) * 4)+:4];
					end
			end
			begin : sv2v_autoblock_4
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_routing_outports_at_update_msg; i = i + 1'd1)
					begin
						reg_file__wdata[(1'd0 * 143) + (76 + (sv2v_cast_4(i) * 4))+:4] = recv_pkt_from_controller_queue__send__msg[80 + (sv2v_cast_4(i) * 4)+:4];
						reg_file__wdata[(1'd0 * 143) + (52 + (sv2v_cast_4(i) * 2))+:2] = recv_pkt_from_controller_queue__send__msg[56 + (sv2v_cast_4(i) * 2)+:2];
					end
			end
			reg_file__wdata[(1'd0 * 143) + 51-:3] = recv_pkt_from_controller_queue__send__msg[55-:3];
			reg_file__wdata[(1'd0 * 143) + 48] = recv_pkt_from_controller_queue__send__msg[52];
		end
		else if (recv_pkt_from_controller_queue__send__val & (((((((recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_ADD_RESPONSE)) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_MUL_RESPONSE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_LOWER))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_UPPER))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_STEP))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_UPDATE_COUNTER_SHADOW_VALUE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_RESET_LEAF_COUNTER)))) begin
			send_to_element__msg = recv_pkt_from_controller_queue__send__msg[179-:180];
			send_to_element__val = 1'd1;
		end
		if (((((((((((((((((((((((recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG)) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_FU))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_FU_CROSSBAR))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_ROUTING_CROSSBAR))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_LAUNCH))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_TERMINATE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_PAUSE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_PRESERVE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_RESUME))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_TOTAL_CTRL_COUNT))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_COUNT_PER_ITER))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_CTRL_LOWER_BOUND))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_RECORD_PHI_ADDR))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_ADD_RESPONSE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_STREAMING_LD_START_ADDR))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_STREAMING_LD_STRIDE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_STREAMING_LD_END_ADDR))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_MUL_RESPONSE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_LOWER))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_UPPER))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_STEP))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_UPDATE_COUNTER_SHADOW_VALUE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_RESET_LEAF_COUNTER)))
			recv_pkt_from_controller_queue__send__rdy = 1'd1;
	end
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : update_prologue_outport
		if (_sv2v_0)
			;
		prologue_count_outport_fu = prologue_count_reg_fu[reg_file__raddr[1'd0 * 4+:4]];
		begin : sv2v_autoblock_5
			reg [31:0] addr;
			for (addr = 1'd0; addr < __const__ctrl_mem_size_at_update_prologue_outport; addr = addr + 1'd1)
				begin
					begin : sv2v_autoblock_6
						reg [31:0] i;
						for (i = 1'd0; i < __const__num_routing_xbar_inports_at_update_prologue_outport; i = i + 1'd1)
							prologue_count_outport_routing_crossbar[(((15 - sv2v_cast_4(addr)) * 12) + (11 - sv2v_cast_4(i))) * 3+:3] = prologue_count_reg_routing_crossbar[sv2v_cast_4(addr)][sv2v_cast_4(i)];
					end
					begin : sv2v_autoblock_7
						reg [31:0] i;
						for (i = 1'd0; i < __const__num_fu_outports_at_update_prologue_outport; i = i + 1'd1)
							prologue_count_outport_fu_crossbar[(((15 - sv2v_cast_4(addr)) * 2) + (1 - sv2v_cast_1(i))) * 3+:3] = prologue_count_reg_fu_crossbar[sv2v_cast_4(addr)][sv2v_cast_1(i)];
					end
				end
		end
	end
	always @(*) begin : update_send_ctrl
		if (_sv2v_0)
			;
		send_ctrl__val = 1'd0;
		if (start_iterate_ctrl == 1'd1) begin
			if (sent_complete)
				send_ctrl__val = 1'd0;
			else if (((total_ctrl_steps_val > 11'd0) & (times == total_ctrl_steps_val)) | (reg_file__rdata[(1'd0 * 143) + 142-:7] == __const__OPT_START))
				send_ctrl__val = 1'd0;
			else
				send_ctrl__val = 1'd1;
		end
		if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_TERMINATE)))
			send_ctrl__val = 1'd0;
	end
	always @(*) begin : update_send_pkt_to_controller
		if (_sv2v_0)
			;
		send_pkt_to_controller__val = 1'd0;
		send_pkt_to_controller__msg = {5'd0, __const__num_tiles_at_update_send_pkt_to_controller, 15'h0000, sv2v_cast_6(__const__CMD_COMPLETE), 174'h00000000000000000000000000000000000000000000};
		recv_from_element_queue__send__rdy = 1'd0;
		if (start_iterate_ctrl == 1'd1) begin
			if (recv_from_element_queue__send__val & ~sent_complete) begin
				send_pkt_to_controller__msg = {tile_id, __const__num_tiles_at_update_send_pkt_to_controller, 15'h0000, recv_from_element_queue__send__msg};
				send_pkt_to_controller__val = 1'd1;
				recv_from_element_queue__send__rdy = send_pkt_to_controller__rdy;
			end
			else if (((total_ctrl_steps_val > 11'd0) & (times == total_ctrl_steps_val)) | (reg_file__rdata[(1'd0 * 143) + 142-:7] == __const__OPT_START)) begin
				if (((~sent_complete & (total_ctrl_steps_val > 11'd0)) & (times == total_ctrl_steps_val)) & start_iterate_ctrl) begin
					send_pkt_to_controller__msg = {tile_id, __const__num_tiles_at_update_send_pkt_to_controller, 15'h0000, sv2v_cast_6(__const__CMD_COMPLETE), 174'h00000000000000000000000000000000000000000000};
					send_pkt_to_controller__val = 1'd1;
				end
			end
		end
	end
	always @(*) begin : update_upper_bound
		if (_sv2v_0)
			;
		ctrl_count_upper_bound = {1'b0, ctrl_count_lower_bound} + {{2 {1'b0}}, ctrl_count_per_iter_val};
	end
	always @(posedge clk) begin : issue_complete
		if (reset)
			sent_complete <= 1'd0;
		else if ((send_pkt_to_controller__val & send_pkt_to_controller__rdy) & (send_pkt_to_controller__msg[179-:6] == sv2v_cast_6(__const__CMD_COMPLETE)))
			sent_complete <= 1'd1;
		else if (recv_pkt_from_controller_queue__send__val & ((recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_LAUNCH)) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_RESUME))))
			sent_complete <= 1'd0;
	end
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	always @(posedge clk) begin : update_ctrl_count_per_iter
		if (reset)
			ctrl_count_per_iter_val <= 3'd4;
		else if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_COUNT_PER_ITER)))
			ctrl_count_per_iter_val <= sv2v_cast_3(recv_pkt_from_controller_queue__send__msg[173-:16]);
	end
	always @(posedge clk) begin : update_lower_bound
		if (reset)
			ctrl_count_lower_bound <= 4'd0;
		else if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_CTRL_LOWER_BOUND)))
			ctrl_count_lower_bound <= sv2v_cast_4(recv_pkt_from_controller_queue__send__msg[173-:16]);
	end
	always @(posedge clk) begin : update_prologue_reg
		if (reset) begin : sv2v_autoblock_8
			reg [31:0] addr;
			for (addr = 1'd0; addr < __const__ctrl_mem_size_at_update_prologue_reg; addr = addr + 1'd1)
				begin
					begin : sv2v_autoblock_9
						reg [31:0] i;
						for (i = 1'd0; i < __const__num_routing_xbar_inports_at_update_prologue_reg; i = i + 1'd1)
							prologue_count_reg_routing_crossbar[sv2v_cast_4(addr)][sv2v_cast_4(i)] <= 3'd0;
					end
					begin : sv2v_autoblock_10
						reg [31:0] i;
						for (i = 1'd0; i < __const__num_fu_outports_at_update_prologue_reg; i = i + 1'd1)
							prologue_count_reg_fu_crossbar[sv2v_cast_4(addr)][sv2v_cast_1(i)] <= 3'd0;
					end
				end
		end
		else if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_ROUTING_CROSSBAR))) begin
			__tmpvar__update_prologue_reg_temp_routing_crossbar_in = recv_pkt_from_controller_queue__send__msg[80 + (4'd0 * 4)+:4];
			if (__tmpvar__update_prologue_reg_temp_routing_crossbar_in > 4'd0)
				prologue_count_reg_routing_crossbar[recv_pkt_from_controller_queue__send__msg[3-:4]][__tmpvar__update_prologue_reg_temp_routing_crossbar_in - 4'd1] <= sv2v_cast_3(recv_pkt_from_controller_queue__send__msg[173-:16]);
		end
		else if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_FU_CROSSBAR))) begin
			__tmpvar__update_prologue_reg_temp_fu_crossbar_in = recv_pkt_from_controller_queue__send__msg[56 + (4'd0 * 2)+:2];
			prologue_count_reg_fu_crossbar[recv_pkt_from_controller_queue__send__msg[3-:4]][sv2v_cast_1(__tmpvar__update_prologue_reg_temp_fu_crossbar_in)] <= sv2v_cast_3(recv_pkt_from_controller_queue__send__msg[173-:16]);
		end
	end
	always @(posedge clk) begin : update_raddr_and_fu_prologue
		if (reset) begin
			times <= 11'd0;
			reg_file__raddr[1'd0 * 4+:4] <= 4'd0;
			begin : sv2v_autoblock_11
				reg [31:0] i;
				for (i = 1'd0; i < __const__ctrl_mem_size_at_update_raddr_and_fu_prologue; i = i + 1'd1)
					prologue_count_reg_fu[sv2v_cast_4(i)] <= 3'd0;
			end
		end
		else if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_CTRL_LOWER_BOUND)))
			reg_file__raddr[1'd0 * 4+:4] <= sv2v_cast_4(recv_pkt_from_controller_queue__send__msg[173-:16]);
		else if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_TERMINATE)))
			times <= 11'd0;
		else begin
			if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_FU)))
				prologue_count_reg_fu[recv_pkt_from_controller_queue__send__msg[3-:4]] <= sv2v_cast_3(recv_pkt_from_controller_queue__send__msg[173-:16]);
			if (start_iterate_ctrl == 1'd1) begin
				if ((((total_ctrl_steps_val == 11'd0) | (times < total_ctrl_steps_val)) & send_ctrl__rdy) & send_ctrl__val)
					times <= times + 11'd1;
				if (send_ctrl__rdy & send_ctrl__val) begin
					if ({1'b0, reg_file__raddr[1'd0 * 4+:4]} == (ctrl_count_upper_bound - 5'd1))
						reg_file__raddr[1'd0 * 4+:4] <= ctrl_count_lower_bound;
					else
						reg_file__raddr[1'd0 * 4+:4] <= reg_file__raddr[1'd0 * 4+:4] + 4'd1;
					if (prologue_count_reg_fu[reg_file__raddr[1'd0 * 4+:4]] > 3'd0)
						prologue_count_reg_fu[reg_file__raddr[1'd0 * 4+:4]] <= prologue_count_reg_fu[reg_file__raddr[1'd0 * 4+:4]] - 3'd1;
				end
			end
		end
	end
	function automatic [10:0] sv2v_cast_11;
		input reg [10:0] inp;
		sv2v_cast_11 = inp;
	endfunction
	always @(posedge clk) begin : update_total_ctrl_steps
		if (reset)
			total_ctrl_steps_val <= 11'd4;
		else if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_TOTAL_CTRL_COUNT)))
			total_ctrl_steps_val <= sv2v_cast_11(recv_pkt_from_controller_queue__send__msg[173-:16]);
	end
	always @(posedge clk) begin : update_whether_we_can_iterate_ctrl
		if (reset)
			start_iterate_ctrl <= 1'd0;
		else if (recv_pkt_from_controller_queue__send__val) begin
			if ((recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_LAUNCH)) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_RESUME)))
				start_iterate_ctrl <= 1'd1;
			else if (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_TERMINATE))
				start_iterate_ctrl <= 1'd0;
		end
	end
	assign reg_file__clk = clk;
	assign reg_file__reset = reset;
	assign recv_pkt_from_controller_queue__clk = clk;
	assign recv_pkt_from_controller_queue__reset = reset;
	assign recv_from_element_queue__clk = clk;
	assign recv_from_element_queue__reset = reset;
	assign send_ctrl__msg = reg_file__rdata[0+:143];
	assign recv_pkt_from_controller_queue__recv__msg = recv_pkt_from_controller__msg;
	assign recv_pkt_from_controller__rdy = recv_pkt_from_controller_queue__recv__rdy;
	assign recv_pkt_from_controller_queue__recv__val = recv_pkt_from_controller__val;
	assign recv_from_element_queue__recv__msg = recv_from_element__msg;
	assign recv_from_element__rdy = recv_from_element_queue__recv__rdy;
	assign recv_from_element_queue__recv__val = recv_from_element__val;
	initial _sv2v_0 = 0;
endmodule
module MulRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_zero = 19'h00000;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [0:0] __const__latency_at_proceed_latency = 1'd1;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_MUL = 7'd7;
	localparam [6:0] __const__OPT_MUL_CONST = 7'd29;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [0:0] latency;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_comb_logic; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_MUL) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] * recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_MUL_CONST) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] * recv_const__msg[18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = recv_in__msg[((3 - in0_idx) * 19) + 2] & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_const__val;
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_const__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : proceed_latency
		if (recv_opt__msg[142-:7] == __const__OPT_START)
			latency <= 1'd0;
		else if (latency == (__const__latency_at_proceed_latency - 1'd1))
			latency <= 1'd0;
		else
			latency <= latency + 1'd1;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign vector_factor_power = 3'd0;
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	initial _sv2v_0 = 0;
endmodule
module ShifterRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_zero = 19'h00000;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [0:0] __const__latency_at_proceed_latency = 1'd1;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_LLS = 7'd5;
	localparam [6:0] __const__OPT_LRS = 7'd6;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [0:0] latency;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_comb_logic; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_LLS) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] << recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_LRS) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] >> recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : proceed_latency
		if (recv_opt__msg[142-:7] == __const__OPT_START)
			latency <= 1'd0;
		else if (latency == (__const__latency_at_proceed_latency - 1'd1))
			latency <= 1'd0;
		else
			latency <= latency + 1'd1;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign vector_factor_power = 3'd0;
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	initial _sv2v_0 = 0;
endmodule
module LogicRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_zero = 19'h00000;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [0:0] __const__latency_at_proceed_latency = 1'd1;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_OR = 7'd8;
	localparam [6:0] __const__OPT_AND = 7'd10;
	localparam [6:0] __const__OPT_BIT_NOT = 7'd43;
	localparam [6:0] __const__OPT_NOT = 7'd11;
	localparam [6:0] __const__OPT_XOR = 7'd9;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [0:0] latency;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_comb_logic; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_OR) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] | recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_AND) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] & recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_BIT_NOT) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = ~recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = recv_in__msg[((3 - in0_idx) * 19) + 2] & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_NOT) begin
				if (recv_in__msg[((3 - in0_idx) * 19) + 18-:16] == 16'd0)
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = 16'd1;
				else
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = 16'd0;
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = recv_in__msg[((3 - in0_idx) * 19) + 2] & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_XOR) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] ^ recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : proceed_latency
		if (recv_opt__msg[142-:7] == __const__OPT_START)
			latency <= 1'd0;
		else if (latency == (__const__latency_at_proceed_latency - 1'd1))
			latency <= 1'd0;
		else
			latency <= latency + 1'd1;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign vector_factor_power = 3'd0;
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	initial _sv2v_0 = 0;
endmodule
module SelRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_zero = 19'h00000;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_SEL = 7'd27;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [2:0] in2;
	wire [1:0] in2_idx;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		in2 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = send_out__rdy[(1 - 1'd0) + 0+:1];
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_comb_logic; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd2 * 3)+:3] != 3'd0)
				in2 = recv_opt__msg[124 + (2'd2 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_SEL) begin
				if (recv_in__msg[((3 - in0_idx) * 19) + 18-:16] == 16'd1)
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = recv_in__msg[(3 - in1_idx) * 19+:19];
				else
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = recv_in__msg[(3 - in2_idx) * 19+:19];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = ((recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & recv_in__msg[((3 - in2_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = (recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1]) & recv_in__val[3 - in2_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in2_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
				recv_in__rdy[3 - in2_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	assign in2_idx = in2[1:0];
	assign vector_factor_power = 3'd0;
	initial _sv2v_0 = 0;
endmodule
module RetRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_zero = 19'h00000;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [0:0] __const__latency_at_proceed_latency = 1'd1;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_RET = 7'd35;
	localparam [3:0] __const__CMD_COMPLETE = 4'd14;
	localparam [6:0] __const__OPT_RET_VOID = 7'd64;
	localparam [4:0] __const__ctrl_mem_size_at_update_already_done = 5'd16;
	reg [0:0] already_done [0:15];
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [0:0] latency;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	function automatic [5:0] sv2v_cast_6;
		input reg [5:0] inp;
		sv2v_cast_6 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] j;
			for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(j)) * 19+:19] = 19'h00000;
				end
		end
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_RET) begin
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				if (already_done[ctrl_addr_inport]) begin
					recv_in__rdy[3 - in0_idx+:1] = recv_all_val;
					recv_opt__rdy = recv_all_val;
				end
				else if (recv_in__msg[((3 - in0_idx) * 19) + 2]) begin
					send_to_ctrl_mem__val = recv_all_val & reached_vector_factor;
					send_to_ctrl_mem__msg = {sv2v_cast_6(__const__CMD_COMPLETE), recv_in__msg[(3 - in0_idx) * 19+:19], 8'd0, recv_opt__msg, 4'd0};
					recv_in__rdy[3 - in0_idx+:1] = (recv_all_val & reached_vector_factor) & send_to_ctrl_mem__rdy;
					recv_opt__rdy = (recv_all_val & reached_vector_factor) & send_to_ctrl_mem__rdy;
				end
				else begin
					recv_in__rdy[3 - in0_idx+:1] = recv_all_val & reached_vector_factor;
					recv_opt__rdy = recv_all_val & reached_vector_factor;
				end
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_RET_VOID) begin
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				if (already_done[ctrl_addr_inport]) begin
					recv_in__rdy[3 - in0_idx+:1] = recv_all_val;
					recv_opt__rdy = recv_all_val;
				end
				else if (recv_in__msg[((3 - in0_idx) * 19) + 2]) begin
					send_to_ctrl_mem__val = recv_all_val & reached_vector_factor;
					send_to_ctrl_mem__msg = {sv2v_cast_6(__const__CMD_COMPLETE), 27'h0000000, recv_opt__msg, 4'd0};
					recv_in__rdy[3 - in0_idx+:1] = (recv_all_val & reached_vector_factor) & send_to_ctrl_mem__rdy;
					recv_opt__rdy = (recv_all_val & reached_vector_factor) & send_to_ctrl_mem__rdy;
				end
				else begin
					recv_in__rdy[3 - in0_idx+:1] = recv_all_val & reached_vector_factor;
					recv_opt__rdy = recv_all_val & reached_vector_factor;
				end
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : proceed_latency
		if (recv_opt__msg[142-:7] == __const__OPT_START)
			latency <= 1'd0;
		else if (latency == (__const__latency_at_proceed_latency - 1'd1))
			latency <= 1'd0;
		else
			latency <= latency + 1'd1;
	end
	function automatic [3:0] sv2v_cast_4;
		input reg [3:0] inp;
		sv2v_cast_4 = inp;
	endfunction
	always @(posedge clk) begin : update_already_done
		if (reset | clear) begin : sv2v_autoblock_3
			reg [31:0] i;
			for (i = 1'd0; i < __const__ctrl_mem_size_at_update_already_done; i = i + 1'd1)
				already_done[sv2v_cast_4(i)] <= 1'd0;
		end
		else if ((((((recv_opt__val & ((recv_opt__msg[142-:7] == __const__OPT_RET) | (recv_opt__msg[142-:7] == __const__OPT_RET_VOID))) & ~already_done[ctrl_addr_inport]) & recv_all_val) & recv_in__msg[((3 - in0_idx) * 19) + 2]) & send_to_ctrl_mem__val) & send_to_ctrl_mem__rdy) begin : sv2v_autoblock_4
			reg [31:0] i;
			for (i = 1'd0; i < __const__ctrl_mem_size_at_update_already_done; i = i + 1'd1)
				if (sv2v_cast_4(i) == ctrl_addr_inport)
					already_done[sv2v_cast_4(i)] <= 1'd1;
				else
					already_done[sv2v_cast_4(i)] <= already_done[sv2v_cast_4(i)];
		end
		else begin : sv2v_autoblock_5
			reg [31:0] i;
			for (i = 1'd0; i < __const__ctrl_mem_size_at_update_already_done; i = i + 1'd1)
				already_done[sv2v_cast_4(i)] <= already_done[sv2v_cast_4(i)];
		end
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign vector_factor_power = 3'd0;
	assign in0_idx = in0[1:0];
	initial _sv2v_0 = 0;
endmodule
module PhiRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_zero = 19'h00000;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [0:0] __const__latency_at_proceed_latency = 1'd1;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_PHI = 7'd17;
	localparam [6:0] __const__OPT_PHI_START = 7'd84;
	localparam [6:0] __const__OPT_PHI_CONST = 7'd32;
	reg [0:0] first;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [0:0] latency;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_comb_logic; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_PHI) begin
				if (recv_in__msg[((3 - in0_idx) * 19) + 2] == 1'd1) begin
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = reached_vector_factor;
				end
				else if (recv_in__msg[((3 - in1_idx) * 19) + 2] == 1'd1) begin
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = reached_vector_factor;
				end
				else begin
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = 1'd0;
				end
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_PHI_START) begin
				if (first) begin
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = reached_vector_factor;
				end
				else if (recv_in__msg[((3 - in0_idx) * 19) + 2] == 1'd1) begin
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = reached_vector_factor;
				end
				else if (recv_in__msg[((3 - in1_idx) * 19) + 2] == 1'd1) begin
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = reached_vector_factor;
				end
				else begin
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = 1'd0;
				end
				recv_all_val = (first & recv_in__val[3 - in0_idx+:1]) | ((~first & recv_in__val[3 - in0_idx+:1]) & recv_in__val[3 - in1_idx+:1]);
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = (~first & recv_all_val) & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_PHI_CONST) begin
				if (first)
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_const__msg[18-:16];
				else
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
				recv_all_val = (first & recv_const__val) | (~first & recv_in__val[3 - in0_idx+:1]);
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_const__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				if (first)
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = recv_const__msg[2] & reached_vector_factor;
				else
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = recv_in__msg[((3 - in0_idx) * 19) + 2] & reached_vector_factor;
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : br_start_once
		if (reset | clear)
			first <= 1'd1;
		if (((recv_opt__msg[142-:7] == __const__OPT_PHI_CONST) | (recv_opt__msg[142-:7] == __const__OPT_PHI_START)) & reached_vector_factor)
			first <= 1'd0;
	end
	always @(posedge clk) begin : proceed_latency
		if (recv_opt__msg[142-:7] == __const__OPT_START)
			latency <= 1'd0;
		else if (latency == (__const__latency_at_proceed_latency - 1'd1))
			latency <= 1'd0;
		else
			latency <= latency + 1'd1;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign vector_factor_power = 3'd0;
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	initial _sv2v_0 = 0;
endmodule
module AdderRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_zero = 19'h00000;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [0:0] __const__latency_at_proceed_latency = 1'd1;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_ADD = 7'd2;
	localparam [6:0] __const__OPT_ADD_CONST = 7'd25;
	localparam [6:0] __const__OPT_INC = 7'd3;
	localparam [6:0] __const__OPT_SUB = 7'd4;
	localparam [6:0] __const__OPT_SUB_CONST = 7'd36;
	localparam [6:0] __const__OPT_PAS = 7'd31;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [0:0] latency;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_comb_logic; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_ADD) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] + recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_ADD_CONST) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] + recv_const__msg[18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_const__msg[2]) & reached_vector_factor;
				recv_const__rdy = send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_const__val;
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_const__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_INC) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] + 16'd1;
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = recv_in__msg[((3 - in0_idx) * 19) + 2] & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_SUB) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] - recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_SUB_CONST) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] - recv_const__msg[18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_const__msg[2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_const__val;
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_PAS) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = recv_in__msg[((3 - in0_idx) * 19) + 2] & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : proceed_latency
		if (recv_opt__msg[142-:7] == __const__OPT_START)
			latency <= 1'd0;
		else if (latency == (__const__latency_at_proceed_latency - 1'd1))
			latency <= 1'd0;
		else
			latency <= latency + 1'd1;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign vector_factor_power = 3'd0;
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	initial _sv2v_0 = 0;
endmodule
module MemUnitRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_LD = 7'd12;
	localparam [6:0] __const__OPT_ADD_CONST_LD = 7'd81;
	localparam [6:0] __const__OPT_LD_CONST = 7'd28;
	localparam [6:0] __const__OPT_STR = 7'd13;
	localparam [6:0] __const__OPT_STR_CONST = 7'd58;
	reg [0:0] already_sent_raddr;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	wire [3:0] recv_in_val_vector;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	function automatic [7:0] sv2v_cast_8;
		input reg [7:0] inp;
		sv2v_cast_8 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_comb_logic; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
		end
		to_mem_waddr__val = 1'd0;
		to_mem_waddr__msg = 8'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = 19'h00000;
		to_mem_raddr__val = 1'd0;
		to_mem_raddr__msg = 8'd0;
		from_mem_rdata__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_LD) begin
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & to_mem_raddr__rdy;
				to_mem_raddr__msg = sv2v_cast_8(recv_in__msg[((3 - in0_idx) * 19) + ((3 + 4'd7) >= (3 + 4'd0) ? 3 + 4'd7 : ((3 + 4'd7) + ((3 + 4'd7) >= (3 + 4'd0) ? ((3 + 4'd7) - (3 + 4'd0)) + 1 : ((3 + 4'd0) - (3 + 4'd7)) + 1)) - 1)-:((3 + 4'd7) >= (3 + 4'd0) ? ((3 + 4'd7) - (3 + 4'd0)) + 1 : ((3 + 4'd0) - (3 + 4'd7)) + 1)]);
				if (recv_all_val & (recv_in__msg[((3 - in0_idx) * 19) + 2] == 1'd0))
					to_mem_raddr__val = 1'd0;
				else
					to_mem_raddr__val = recv_all_val & ~already_sent_raddr;
				from_mem_rdata__rdy = send_out__rdy[(1 - 1'd0) + 0+:1];
				if (recv_all_val & (recv_in__msg[((3 - in0_idx) * 19) + 2] == 1'd0)) begin
					send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = 1'd0;
					recv_opt__rdy = send_out__rdy[(1 - 1'd0) + 0+:1];
				end
				else begin
					send_out__val[(1 - 1'd0) + 0+:1] = from_mem_rdata__val;
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = from_mem_rdata__msg;
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = from_mem_rdata__msg[2] & reached_vector_factor;
					recv_opt__rdy = send_out__rdy[(1 - 1'd0) + 0+:1] & from_mem_rdata__val;
				end
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_ADD_CONST_LD) begin
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_const__val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & to_mem_raddr__rdy;
				recv_const__rdy = 1'd1;
				to_mem_raddr__msg = sv2v_cast_8(recv_in__msg[((3 - in0_idx) * 19) + ((3 + 4'd7) >= (3 + 4'd0) ? 3 + 4'd7 : ((3 + 4'd7) + ((3 + 4'd7) >= (3 + 4'd0) ? ((3 + 4'd7) - (3 + 4'd0)) + 1 : ((3 + 4'd0) - (3 + 4'd7)) + 1)) - 1)-:((3 + 4'd7) >= (3 + 4'd0) ? ((3 + 4'd7) - (3 + 4'd0)) + 1 : ((3 + 4'd0) - (3 + 4'd7)) + 1)] + recv_const__msg[3 + 4'd7:3 + 4'd0]);
				if (recv_all_val & (recv_in__msg[((3 - in0_idx) * 19) + 2] == 1'd0))
					to_mem_raddr__val = 1'd0;
				else
					to_mem_raddr__val = recv_all_val & ~already_sent_raddr;
				from_mem_rdata__rdy = send_out__rdy[(1 - 1'd0) + 0+:1];
				if (recv_all_val & (recv_in__msg[((3 - in0_idx) * 19) + 2] == 1'd0)) begin
					send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = 1'd0;
					recv_opt__rdy = send_out__rdy[(1 - 1'd0) + 0+:1];
				end
				else begin
					send_out__val[(1 - 1'd0) + 0+:1] = from_mem_rdata__val;
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = from_mem_rdata__msg;
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = from_mem_rdata__msg[2] & reached_vector_factor;
					recv_opt__rdy = send_out__rdy[(1 - 1'd0) + 0+:1] & from_mem_rdata__val;
				end
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_LD_CONST) begin
				recv_all_val = recv_const__val;
				recv_const__rdy = 1'd1;
				to_mem_raddr__msg = sv2v_cast_8(recv_const__msg[3 + 4'd7:3 + 4'd0]);
				to_mem_raddr__val = recv_all_val & ~already_sent_raddr;
				from_mem_rdata__rdy = send_out__rdy[(1 - 1'd0) + 0+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = from_mem_rdata__val;
				send_out__msg[((1 - 1'd0) + 0) * 19+:19] = from_mem_rdata__msg;
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_const__msg[2] & from_mem_rdata__msg[2]) & reached_vector_factor;
				recv_opt__rdy = send_out__rdy[(1 - 1'd0) + 0+:1] & from_mem_rdata__val;
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_STR) begin
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				recv_in__rdy[3 - in0_idx+:1] = (recv_all_val & to_mem_waddr__rdy) & to_mem_wdata__rdy;
				recv_in__rdy[3 - in1_idx+:1] = (recv_all_val & to_mem_waddr__rdy) & to_mem_wdata__rdy;
				to_mem_waddr__msg = sv2v_cast_8(recv_in__msg[((3 - in0_idx) * 19) + ((3 + 4'd7) >= (3 + 4'd0) ? 3 + 4'd7 : ((3 + 4'd7) + ((3 + 4'd7) >= (3 + 4'd0) ? ((3 + 4'd7) - (3 + 4'd0)) + 1 : ((3 + 4'd0) - (3 + 4'd7)) + 1)) - 1)-:((3 + 4'd7) >= (3 + 4'd0) ? ((3 + 4'd7) - (3 + 4'd0)) + 1 : ((3 + 4'd0) - (3 + 4'd7)) + 1)]);
				to_mem_waddr__val = recv_all_val;
				to_mem_wdata__msg = recv_in__msg[(3 - in1_idx) * 19+:19];
				to_mem_wdata__msg[2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				to_mem_wdata__val = recv_all_val;
				send_out__val[(1 - 1'd0) + 0+:1] = 1'd0;
				recv_opt__rdy = (recv_all_val & to_mem_waddr__rdy) & to_mem_wdata__rdy;
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_STR_CONST) begin
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_const__val;
				recv_const__rdy = (recv_all_val & to_mem_waddr__rdy) & to_mem_wdata__rdy;
				recv_in__rdy[3 - in0_idx+:1] = (recv_all_val & to_mem_waddr__rdy) & to_mem_wdata__rdy;
				to_mem_waddr__msg = sv2v_cast_8(recv_const__msg[3 + 4'd7:3 + 4'd0]);
				to_mem_waddr__val = (recv_all_val & recv_in__msg[((3 - in0_idx) * 19) + 2]) & recv_const__msg[2];
				to_mem_wdata__msg = recv_in__msg[(3 - in0_idx) * 19+:19];
				to_mem_wdata__msg[2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_const__msg[2]) & reached_vector_factor;
				to_mem_wdata__val = (recv_all_val & recv_in__msg[((3 - in0_idx) * 19) + 2]) & recv_const__msg[2];
				send_out__val[(1 - 1'd0) + 0+:1] = 1'd0;
				recv_opt__rdy = (recv_all_val & to_mem_waddr__rdy) & to_mem_wdata__rdy;
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : update_already_sent_raddr
		if (reset)
			already_sent_raddr <= 1'd0;
		else if (~recv_opt__val)
			already_sent_raddr <= 1'd0;
		else if (from_mem_rdata__val & from_mem_rdata__rdy)
			already_sent_raddr <= 1'd0;
		else if ((to_mem_raddr__val & to_mem_raddr__rdy) & ~already_sent_raddr)
			already_sent_raddr <= 1'd1;
		else
			already_sent_raddr <= already_sent_raddr;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	assign vector_factor_power = 3'd0;
	initial _sv2v_0 = 0;
endmodule
module GrantRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_zero = 19'h00000;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [0:0] __const__latency_at_proceed_latency = 1'd1;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_GRT_PRED = 7'd16;
	localparam [6:0] __const__OPT_GRT_ALWAYS = 7'd34;
	localparam [6:0] __const__OPT_GRT_ONCE = 7'd47;
	reg [0:0] already_grt_once;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [0:0] latency;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_comb_logic; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_GRT_PRED) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
				if (recv_in__msg[((3 - in1_idx) * 19) + 18-:16] != 16'd0)
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				else
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = 1'd0;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_GRT_ALWAYS) begin
				send_out__msg[((1 - 1'd0) + 0) * 19+:19] = recv_in__msg[(3 - in0_idx) * 19+:19];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_GRT_ONCE) begin
				send_out__msg[((1 - 1'd0) + 0) * 19+:19] = recv_in__msg[(3 - in0_idx) * 19+:19];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = reached_vector_factor & ~already_grt_once;
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : proceed_latency
		if (recv_opt__msg[142-:7] == __const__OPT_START)
			latency <= 1'd0;
		else if (latency == (__const__latency_at_proceed_latency - 1'd1))
			latency <= 1'd0;
		else
			latency <= latency + 1'd1;
	end
	always @(posedge clk) begin : record_grt_once
		if (reset | clear)
			already_grt_once <= 1'd0;
		else if (((~already_grt_once & send_out__val[(1 - 1'd0) + 0+:1]) & send_out__rdy[(1 - 1'd0) + 0+:1]) & (recv_opt__msg[142-:7] == __const__OPT_GRT_ONCE))
			already_grt_once <= 1'd1;
		else
			already_grt_once <= already_grt_once;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign vector_factor_power = 3'd0;
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	initial _sv2v_0 = 0;
endmodule
module TemplateRTL__86a84936c5d8479c (
	clear,
	clk,
	ctrl_addr_inport,
	is_composite_out,
	prologue_count_inport,
	reset,
	tile_id,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	recv_pkt_from_controller__msg,
	recv_pkt_from_controller__rdy,
	recv_pkt_from_controller__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [3:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	output wire [0:0] is_composite_out;
	input wire [2:0] prologue_count_inport;
	input wire [0:0] reset;
	input wire [4:0] tile_id;
	input wire [75:0] from_mem_rdata__msg;
	output wire [3:0] from_mem_rdata__rdy;
	input wire [3:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	input wire [204:0] recv_pkt_from_controller__msg;
	output reg [0:0] recv_pkt_from_controller__rdy;
	input wire [0:0] recv_pkt_from_controller__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output wire [31:0] to_mem_raddr__msg;
	input wire [3:0] to_mem_raddr__rdy;
	output wire [3:0] to_mem_raddr__val;
	output wire [31:0] to_mem_waddr__msg;
	input wire [3:0] to_mem_waddr__rdy;
	output wire [3:0] to_mem_waddr__val;
	output wire [75:0] to_mem_wdata__msg;
	input wire [3:0] to_mem_wdata__rdy;
	output wire [3:0] to_mem_wdata__val;
	reg [0:0] all_stage_fus_done;
	wire [18:0] conn_src_data_0;
	wire [18:0] conn_src_data_1;
	wire [18:0] conn_src_data_2;
	wire [0:0] conn_src_val_0;
	wire [0:0] conn_src_val_1;
	wire [0:0] conn_src_val_2;
	reg [3:0] fu_recv_const_rdy_vector;
	reg [3:0] fu_recv_in_rdy_vector [0:3];
	reg [3:0] fu_recv_opt_rdy_vector;
	reg [0:0] fu_stage_rdy [0:3];
	reg [18:0] inter_fu_data [0:2];
	reg [0:0] inter_fu_valid [0:2];
	reg [0:0] is_composite;
	reg [6:0] pattern_reg;
	reg [3:0] recv_from_controller_rdy_vector;
	reg [1:0] stage_reg;
	wire [0:0] fu__clear [0:3];
	wire [0:0] fu__clk [0:3];
	reg [3:0] fu__ctrl_addr_inport [0:3];
	wire [0:0] fu__reset [0:3];
	wire [18:0] fu__from_mem_rdata__msg [0:3];
	wire [0:0] fu__from_mem_rdata__rdy [0:3];
	wire [0:0] fu__from_mem_rdata__val [0:3];
	reg [18:0] fu__recv_const__msg [0:3];
	wire [0:0] fu__recv_const__rdy [0:3];
	reg [0:0] fu__recv_const__val [0:3];
	reg [179:0] fu__recv_from_ctrl_mem__msg [0:3];
	wire [0:0] fu__recv_from_ctrl_mem__rdy [0:3];
	reg [0:0] fu__recv_from_ctrl_mem__val [0:3];
	reg [75:0] fu__recv_in__msg [0:3];
	wire [3:0] fu__recv_in__rdy [0:3];
	reg [3:0] fu__recv_in__val [0:3];
	reg [142:0] fu__recv_opt__msg [0:3];
	wire [0:0] fu__recv_opt__rdy [0:3];
	reg [0:0] fu__recv_opt__val [0:3];
	wire [37:0] fu__send_out__msg [0:3];
	reg [1:0] fu__send_out__rdy [0:3];
	wire [1:0] fu__send_out__val [0:3];
	wire [179:0] fu__send_to_ctrl_mem__msg [0:3];
	reg [0:0] fu__send_to_ctrl_mem__rdy [0:3];
	wire [0:0] fu__send_to_ctrl_mem__val [0:3];
	wire [7:0] fu__to_mem_raddr__msg [0:3];
	wire [0:0] fu__to_mem_raddr__rdy [0:3];
	wire [0:0] fu__to_mem_raddr__val [0:3];
	wire [7:0] fu__to_mem_waddr__msg [0:3];
	wire [0:0] fu__to_mem_waddr__rdy [0:3];
	wire [0:0] fu__to_mem_waddr__val [0:3];
	wire [18:0] fu__to_mem_wdata__msg [0:3];
	wire [0:0] fu__to_mem_wdata__rdy [0:3];
	wire [0:0] fu__to_mem_wdata__val [0:3];
	PhiRTL__60c2e142eb4f83a5 fu__0(
		.clear(fu__clear[0]),
		.clk(fu__clk[0]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[0]),
		.reset(fu__reset[0]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[0]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[0]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[0]),
		.recv_const__msg(fu__recv_const__msg[0]),
		.recv_const__rdy(fu__recv_const__rdy[0]),
		.recv_const__val(fu__recv_const__val[0]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[0]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[0]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[0]),
		.recv_in__msg(fu__recv_in__msg[0]),
		.recv_in__rdy(fu__recv_in__rdy[0]),
		.recv_in__val(fu__recv_in__val[0]),
		.recv_opt__msg(fu__recv_opt__msg[0]),
		.recv_opt__rdy(fu__recv_opt__rdy[0]),
		.recv_opt__val(fu__recv_opt__val[0]),
		.send_out__msg(fu__send_out__msg[0]),
		.send_out__rdy(fu__send_out__rdy[0]),
		.send_out__val(fu__send_out__val[0]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[0]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[0]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[0]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[0]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[0]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[0]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[0]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[0]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[0]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[0]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[0]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[0])
	);
	AdderRTL__60c2e142eb4f83a5 fu__1(
		.clear(fu__clear[1]),
		.clk(fu__clk[1]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[1]),
		.reset(fu__reset[1]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[1]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[1]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[1]),
		.recv_const__msg(fu__recv_const__msg[1]),
		.recv_const__rdy(fu__recv_const__rdy[1]),
		.recv_const__val(fu__recv_const__val[1]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[1]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[1]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[1]),
		.recv_in__msg(fu__recv_in__msg[1]),
		.recv_in__rdy(fu__recv_in__rdy[1]),
		.recv_in__val(fu__recv_in__val[1]),
		.recv_opt__msg(fu__recv_opt__msg[1]),
		.recv_opt__rdy(fu__recv_opt__rdy[1]),
		.recv_opt__val(fu__recv_opt__val[1]),
		.send_out__msg(fu__send_out__msg[1]),
		.send_out__rdy(fu__send_out__rdy[1]),
		.send_out__val(fu__send_out__val[1]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[1]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[1]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[1]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[1]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[1]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[1]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[1]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[1]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[1]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[1]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[1]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[1])
	);
	MemUnitRTL__60c2e142eb4f83a5 fu__2(
		.clear(fu__clear[2]),
		.clk(fu__clk[2]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[2]),
		.reset(fu__reset[2]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[2]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[2]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[2]),
		.recv_const__msg(fu__recv_const__msg[2]),
		.recv_const__rdy(fu__recv_const__rdy[2]),
		.recv_const__val(fu__recv_const__val[2]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[2]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[2]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[2]),
		.recv_in__msg(fu__recv_in__msg[2]),
		.recv_in__rdy(fu__recv_in__rdy[2]),
		.recv_in__val(fu__recv_in__val[2]),
		.recv_opt__msg(fu__recv_opt__msg[2]),
		.recv_opt__rdy(fu__recv_opt__rdy[2]),
		.recv_opt__val(fu__recv_opt__val[2]),
		.send_out__msg(fu__send_out__msg[2]),
		.send_out__rdy(fu__send_out__rdy[2]),
		.send_out__val(fu__send_out__val[2]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[2]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[2]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[2]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[2]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[2]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[2]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[2]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[2]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[2]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[2]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[2]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[2])
	);
	GrantRTL__60c2e142eb4f83a5 fu__3(
		.clear(fu__clear[3]),
		.clk(fu__clk[3]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[3]),
		.reset(fu__reset[3]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[3]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[3]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[3]),
		.recv_const__msg(fu__recv_const__msg[3]),
		.recv_const__rdy(fu__recv_const__rdy[3]),
		.recv_const__val(fu__recv_const__val[3]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[3]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[3]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[3]),
		.recv_in__msg(fu__recv_in__msg[3]),
		.recv_in__rdy(fu__recv_in__rdy[3]),
		.recv_in__val(fu__recv_in__val[3]),
		.recv_opt__msg(fu__recv_opt__msg[3]),
		.recv_opt__rdy(fu__recv_opt__rdy[3]),
		.recv_opt__val(fu__recv_opt__val[3]),
		.send_out__msg(fu__send_out__msg[3]),
		.send_out__rdy(fu__send_out__rdy[3]),
		.send_out__val(fu__send_out__val[3]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[3]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[3]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[3]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[3]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[3]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[3]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[3]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[3]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[3]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[3]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[3]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[3])
	);
	reg [0:0] __tmpvar__fsm_seq_t0_is_comp;
	reg [0:0] __tmpvar__fsm_seq_t0_is_last;
	reg [0:0] __tmpvar__comb_logic_t0_is_single;
	always @(*) begin : comb_logic_t0
		if (_sv2v_0)
			;
		send_out__val[(1 - 1'd0) + 0+:1] = 1'd0;
		send_out__msg[((1 - 1'd0) + 0) * 19+:19] = 19'h00000;
		send_out__val[(1 - 1'd1) + 0+:1] = 1'd0;
		send_out__msg[((1 - 1'd1) + 0) * 19+:19] = 19'h00000;
		fu__recv_opt__msg[2'd0] = recv_opt__msg;
		fu__recv_opt__val[2'd0] = 1'd0;
		fu__recv_const__msg[2'd0] = recv_const__msg;
		fu__recv_const__val[2'd0] = recv_const__val;
		fu_recv_const_rdy_vector[2'd0] = fu__recv_const__rdy[2'd0];
		fu_recv_opt_rdy_vector[2'd0] = 1'd0;
		fu_stage_rdy[2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd0] = 1'd0;
		fu__send_out__rdy[2'd0][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd0][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		fu__recv_opt__msg[2'd1] = recv_opt__msg;
		fu__recv_opt__val[2'd1] = 1'd0;
		fu__recv_const__msg[2'd1] = recv_const__msg;
		fu__recv_const__val[2'd1] = recv_const__val;
		fu_recv_const_rdy_vector[2'd1] = fu__recv_const__rdy[2'd1];
		fu_recv_opt_rdy_vector[2'd1] = 1'd0;
		fu_stage_rdy[2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd1] = 1'd0;
		fu__send_out__rdy[2'd1][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd1][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		fu__recv_opt__msg[2'd2] = recv_opt__msg;
		fu__recv_opt__val[2'd2] = 1'd0;
		fu__recv_const__msg[2'd2] = recv_const__msg;
		fu__recv_const__val[2'd2] = recv_const__val;
		fu_recv_const_rdy_vector[2'd2] = fu__recv_const__rdy[2'd2];
		fu_recv_opt_rdy_vector[2'd2] = 1'd0;
		fu_stage_rdy[2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd2] = 1'd0;
		fu__send_out__rdy[2'd2][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd2][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		fu__recv_opt__msg[2'd3] = recv_opt__msg;
		fu__recv_opt__val[2'd3] = 1'd0;
		fu__recv_const__msg[2'd3] = recv_const__msg;
		fu__recv_const__val[2'd3] = recv_const__val;
		fu_recv_const_rdy_vector[2'd3] = fu__recv_const__rdy[2'd3];
		fu_recv_opt_rdy_vector[2'd3] = 1'd0;
		fu_stage_rdy[2'd3] = 1'd0;
		fu__recv_in__msg[2'd3][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd3][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd3] = 1'd0;
		fu__recv_in__msg[2'd3][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd3][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd3] = 1'd0;
		fu__recv_in__msg[2'd3][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd3][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd3] = 1'd0;
		fu__recv_in__msg[2'd3][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd3][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd3] = 1'd0;
		fu__send_out__rdy[2'd3][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd3][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		recv_in__rdy[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		all_stage_fus_done = 1'd0;
		__tmpvar__comb_logic_t0_is_single = 1'd0;
		if ((~is_composite & recv_opt__val) & (prologue_count_inport == 3'd0)) begin
			__tmpvar__comb_logic_t0_is_single = 1'd1;
			if (recv_opt__msg[142-:7] == 7'd90)
				__tmpvar__comb_logic_t0_is_single = 1'd0;
			if (recv_opt__msg[142-:7] == 7'd95)
				__tmpvar__comb_logic_t0_is_single = 1'd0;
			if (recv_opt__msg[142-:7] == 7'd96)
				__tmpvar__comb_logic_t0_is_single = 1'd0;
			if (__tmpvar__comb_logic_t0_is_single) begin
				fu__recv_opt__val[2'd0] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd0] = fu__recv_opt__rdy[2'd0];
				fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
				fu__recv_opt__val[2'd1] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd1] = fu__recv_opt__rdy[2'd1];
				fu_recv_in_rdy_vector[2'd0][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
				fu__recv_opt__val[2'd2] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd2] = fu__recv_opt__rdy[2'd2];
				fu_recv_in_rdy_vector[2'd0][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd3) + 0+:1];
				fu__recv_opt__val[2'd3] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd3] = fu__recv_opt__rdy[2'd3];
				fu_recv_in_rdy_vector[2'd0][2'd3] = fu__recv_in__rdy[2'd3][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd3] = fu__recv_in__rdy[2'd3][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd3] = fu__recv_in__rdy[2'd3][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd3] = fu__recv_in__rdy[2'd3][(3 - 2'd3) + 0+:1];
				recv_opt__rdy = |fu_recv_opt_rdy_vector;
				if (fu__send_out__val[2'd0][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd0][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd0][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd0][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd0][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd0][(1 - 1'd1) + 0+:1];
				end
				if (fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd1][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd1) + 0+:1];
				end
				if (fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd2][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd1) + 0+:1];
				end
				if (fu__send_out__val[2'd3][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd3][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd3][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd3][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd3][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd3][(1 - 1'd1) + 0+:1];
				end
			end
		end
		else if (is_composite) begin
			if (pattern_reg == 7'd90) begin
				if (stage_reg == 2'd0) begin
					fu__recv_opt__val[2'd1] = 1'd1;
					fu__recv_opt__msg[2'd1] = recv_opt__msg;
					fu__recv_opt__msg[2'd1][142-:7] = 7'd2;
					fu_recv_in_rdy_vector[2'd0][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd0) + 0+:1];
					fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd1] = fu__recv_opt__rdy[2'd1];
					all_stage_fus_done = fu_stage_rdy[2'd1];
				end
				if (stage_reg == 2'd1) begin
					fu__recv_opt__val[2'd2] = 1'd1;
					fu__recv_opt__msg[2'd2] = recv_opt__msg;
					fu__recv_opt__msg[2'd2][142-:7] = 7'd12;
					fu__recv_in__msg[2'd2][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[2'd2];
					fu__recv_in__val[2'd2][(3 - 2'd0) + 0+:1] = inter_fu_valid[2'd2];
					fu_recv_in_rdy_vector[2'd1][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd2] = fu__recv_opt__rdy[2'd2];
					all_stage_fus_done = fu_stage_rdy[2'd2];
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1];
					recv_opt__rdy = fu_stage_rdy[2'd2];
				end
			end
			if (pattern_reg == 7'd95) begin
				if (stage_reg == 2'd0) begin
					fu__recv_opt__val[2'd0] = 1'd1;
					fu__recv_opt__msg[2'd0] = recv_opt__msg;
					fu__recv_opt__msg[2'd0][142-:7] = 7'd84;
					fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
					fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd0] = fu__recv_opt__rdy[2'd0];
					all_stage_fus_done = fu_stage_rdy[2'd0];
				end
				if (stage_reg == 2'd1) begin
					fu__recv_opt__val[2'd1] = 1'd1;
					fu__recv_opt__msg[2'd1] = recv_opt__msg;
					fu__recv_opt__msg[2'd1][142-:7] = 7'd2;
					fu__recv_in__msg[2'd1][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[2'd0];
					fu__recv_in__val[2'd1][(3 - 2'd0) + 0+:1] = inter_fu_valid[2'd0];
					fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd1] = fu__recv_opt__rdy[2'd1];
					all_stage_fus_done = fu_stage_rdy[2'd1];
				end
				if (stage_reg == 2'd2) begin
					fu__recv_opt__val[2'd2] = 1'd1;
					fu__recv_opt__msg[2'd2] = recv_opt__msg;
					fu__recv_opt__msg[2'd2][142-:7] = 7'd12;
					fu__recv_in__msg[2'd2][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[2'd2];
					fu__recv_in__val[2'd2][(3 - 2'd0) + 0+:1] = inter_fu_valid[2'd2];
					fu_recv_in_rdy_vector[2'd1][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd2] = fu__recv_opt__rdy[2'd2];
					all_stage_fus_done = fu_stage_rdy[2'd2];
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1];
					recv_opt__rdy = fu_stage_rdy[2'd2];
				end
			end
			if (pattern_reg == 7'd96) begin
				if (stage_reg == 2'd0) begin
					fu__recv_opt__val[2'd0] = 1'd1;
					fu__recv_opt__msg[2'd0] = recv_opt__msg;
					fu__recv_opt__msg[2'd0][142-:7] = 7'd84;
					fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
					fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd0] = fu__recv_opt__rdy[2'd0];
					all_stage_fus_done = fu_stage_rdy[2'd0];
				end
				if (stage_reg == 2'd1) begin
					fu__recv_opt__val[2'd3] = 1'd1;
					fu__recv_opt__msg[2'd3] = recv_opt__msg;
					fu__recv_opt__msg[2'd3][142-:7] = 7'd16;
					fu__recv_in__msg[2'd3][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[2'd1];
					fu__recv_in__val[2'd3][(3 - 2'd0) + 0+:1] = inter_fu_valid[2'd1];
					fu_recv_in_rdy_vector[2'd1][2'd3] = fu__recv_in__rdy[2'd3][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd3] = fu__recv_in__rdy[2'd3][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd3] = fu__recv_in__rdy[2'd3][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd3] = fu__recv_opt__rdy[2'd3];
					all_stage_fus_done = fu_stage_rdy[2'd3];
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd3][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd3][(1 - 1'd0) + 0+:1];
					recv_opt__rdy = fu_stage_rdy[2'd3];
				end
			end
		end
		recv_in__rdy[(3 - 2'd0) + 0+:1] = |fu_recv_in_rdy_vector[2'd0];
		recv_in__rdy[(3 - 2'd1) + 0+:1] = |fu_recv_in_rdy_vector[2'd1];
		recv_in__rdy[(3 - 2'd2) + 0+:1] = |fu_recv_in_rdy_vector[2'd2];
		recv_in__rdy[(3 - 2'd3) + 0+:1] = |fu_recv_in_rdy_vector[2'd3];
		recv_const__rdy = |fu_recv_const_rdy_vector;
		if (prologue_count_inport != 3'd0)
			recv_opt__rdy = 1'd1;
	end
	always @(*) begin : connect_to_controller_t0
		if (_sv2v_0)
			;
		fu__recv_from_ctrl_mem__msg[2'd0] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd0] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd0] = fu__recv_from_ctrl_mem__rdy[2'd0];
		fu__recv_from_ctrl_mem__msg[2'd1] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd1] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd1] = fu__recv_from_ctrl_mem__rdy[2'd1];
		fu__recv_from_ctrl_mem__msg[2'd2] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd2] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd2] = fu__recv_from_ctrl_mem__rdy[2'd2];
		fu__recv_from_ctrl_mem__msg[2'd3] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd3] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd3] = fu__recv_from_ctrl_mem__rdy[2'd3];
		recv_from_ctrl_mem__rdy = |recv_from_controller_rdy_vector;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		send_to_ctrl_mem__val = 1'd0;
		if (fu__send_to_ctrl_mem__val[2'd0]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd0];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd0];
		end
		fu__send_to_ctrl_mem__rdy[2'd0] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd0] = ctrl_addr_inport;
		if (fu__send_to_ctrl_mem__val[2'd1]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd1];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd1];
		end
		fu__send_to_ctrl_mem__rdy[2'd1] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd1] = ctrl_addr_inport;
		if (fu__send_to_ctrl_mem__val[2'd2]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd2];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd2];
		end
		fu__send_to_ctrl_mem__rdy[2'd2] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd2] = ctrl_addr_inport;
		if (fu__send_to_ctrl_mem__val[2'd3]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd3];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd3];
		end
		fu__send_to_ctrl_mem__rdy[2'd3] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd3] = ctrl_addr_inport;
	end
	always @(*) begin : ground_streaming_t0
		if (_sv2v_0)
			;
		recv_pkt_from_controller__rdy = 1'd0;
	end
	always @(posedge clk) begin : fsm_seq_t0
		if (reset) begin
			stage_reg <= 2'd0;
			pattern_reg <= 7'd0;
			is_composite <= 1'd0;
			inter_fu_data[2'd0] <= 19'h00000;
			inter_fu_valid[2'd0] <= 1'd0;
			inter_fu_data[2'd1] <= 19'h00000;
			inter_fu_valid[2'd1] <= 1'd0;
			inter_fu_data[2'd2] <= 19'h00000;
			inter_fu_valid[2'd2] <= 1'd0;
		end
		else if (~is_composite) begin
			if (recv_opt__val & (prologue_count_inport == 3'd0)) begin
				__tmpvar__fsm_seq_t0_is_comp = 1'd0;
				if (recv_opt__msg[142-:7] == 7'd90)
					__tmpvar__fsm_seq_t0_is_comp = 1'd1;
				if (recv_opt__msg[142-:7] == 7'd95)
					__tmpvar__fsm_seq_t0_is_comp = 1'd1;
				if (recv_opt__msg[142-:7] == 7'd96)
					__tmpvar__fsm_seq_t0_is_comp = 1'd1;
				if (__tmpvar__fsm_seq_t0_is_comp) begin
					is_composite <= 1'd1;
					pattern_reg <= recv_opt__msg[142-:7];
					stage_reg <= 2'd0;
					inter_fu_valid[2'd0] <= 1'd0;
					inter_fu_valid[2'd1] <= 1'd0;
					inter_fu_valid[2'd2] <= 1'd0;
				end
			end
		end
		else if (all_stage_fus_done) begin
			if (conn_src_val_0) begin
				inter_fu_data[2'd0] <= conn_src_data_0;
				inter_fu_valid[2'd0] <= 1'd1;
			end
			if (conn_src_val_1) begin
				inter_fu_data[2'd1] <= conn_src_data_1;
				inter_fu_valid[2'd1] <= 1'd1;
			end
			if (conn_src_val_2) begin
				inter_fu_data[2'd2] <= conn_src_data_2;
				inter_fu_valid[2'd2] <= 1'd1;
			end
			__tmpvar__fsm_seq_t0_is_last = 1'd0;
			if (pattern_reg == 7'd90) begin
				if (stage_reg == 2'd1)
					__tmpvar__fsm_seq_t0_is_last = 1'd1;
			end
			if (pattern_reg == 7'd95) begin
				if (stage_reg == 2'd2)
					__tmpvar__fsm_seq_t0_is_last = 1'd1;
			end
			if (pattern_reg == 7'd96) begin
				if (stage_reg == 2'd1)
					__tmpvar__fsm_seq_t0_is_last = 1'd1;
			end
			if (__tmpvar__fsm_seq_t0_is_last) begin
				is_composite <= 1'd0;
				stage_reg <= 2'd0;
				inter_fu_valid[2'd0] <= 1'd0;
				inter_fu_valid[2'd1] <= 1'd0;
				inter_fu_valid[2'd2] <= 1'd0;
			end
			else
				stage_reg <= stage_reg + 2'd1;
		end
	end
	assign fu__clk[0] = clk;
	assign fu__reset[0] = reset;
	assign fu__clk[1] = clk;
	assign fu__reset[1] = reset;
	assign fu__clk[2] = clk;
	assign fu__reset[2] = reset;
	assign fu__clk[3] = clk;
	assign fu__reset[3] = reset;
	assign to_mem_raddr__msg[24+:8] = fu__to_mem_raddr__msg[0];
	assign fu__to_mem_raddr__rdy[0] = to_mem_raddr__rdy[3+:1];
	assign to_mem_raddr__val[3+:1] = fu__to_mem_raddr__val[0];
	assign fu__from_mem_rdata__msg[0] = from_mem_rdata__msg[57+:19];
	assign from_mem_rdata__rdy[3+:1] = fu__from_mem_rdata__rdy[0];
	assign fu__from_mem_rdata__val[0] = from_mem_rdata__val[3+:1];
	assign to_mem_waddr__msg[24+:8] = fu__to_mem_waddr__msg[0];
	assign fu__to_mem_waddr__rdy[0] = to_mem_waddr__rdy[3+:1];
	assign to_mem_waddr__val[3+:1] = fu__to_mem_waddr__val[0];
	assign to_mem_wdata__msg[57+:19] = fu__to_mem_wdata__msg[0];
	assign fu__to_mem_wdata__rdy[0] = to_mem_wdata__rdy[3+:1];
	assign to_mem_wdata__val[3+:1] = fu__to_mem_wdata__val[0];
	assign fu__clear[0] = clear[3+:1];
	assign to_mem_raddr__msg[16+:8] = fu__to_mem_raddr__msg[1];
	assign fu__to_mem_raddr__rdy[1] = to_mem_raddr__rdy[2+:1];
	assign to_mem_raddr__val[2+:1] = fu__to_mem_raddr__val[1];
	assign fu__from_mem_rdata__msg[1] = from_mem_rdata__msg[38+:19];
	assign from_mem_rdata__rdy[2+:1] = fu__from_mem_rdata__rdy[1];
	assign fu__from_mem_rdata__val[1] = from_mem_rdata__val[2+:1];
	assign to_mem_waddr__msg[16+:8] = fu__to_mem_waddr__msg[1];
	assign fu__to_mem_waddr__rdy[1] = to_mem_waddr__rdy[2+:1];
	assign to_mem_waddr__val[2+:1] = fu__to_mem_waddr__val[1];
	assign to_mem_wdata__msg[38+:19] = fu__to_mem_wdata__msg[1];
	assign fu__to_mem_wdata__rdy[1] = to_mem_wdata__rdy[2+:1];
	assign to_mem_wdata__val[2+:1] = fu__to_mem_wdata__val[1];
	assign fu__clear[1] = clear[2+:1];
	assign to_mem_raddr__msg[8+:8] = fu__to_mem_raddr__msg[2];
	assign fu__to_mem_raddr__rdy[2] = to_mem_raddr__rdy[1+:1];
	assign to_mem_raddr__val[1+:1] = fu__to_mem_raddr__val[2];
	assign fu__from_mem_rdata__msg[2] = from_mem_rdata__msg[19+:19];
	assign from_mem_rdata__rdy[1+:1] = fu__from_mem_rdata__rdy[2];
	assign fu__from_mem_rdata__val[2] = from_mem_rdata__val[1+:1];
	assign to_mem_waddr__msg[8+:8] = fu__to_mem_waddr__msg[2];
	assign fu__to_mem_waddr__rdy[2] = to_mem_waddr__rdy[1+:1];
	assign to_mem_waddr__val[1+:1] = fu__to_mem_waddr__val[2];
	assign to_mem_wdata__msg[19+:19] = fu__to_mem_wdata__msg[2];
	assign fu__to_mem_wdata__rdy[2] = to_mem_wdata__rdy[1+:1];
	assign to_mem_wdata__val[1+:1] = fu__to_mem_wdata__val[2];
	assign fu__clear[2] = clear[1+:1];
	assign to_mem_raddr__msg[0+:8] = fu__to_mem_raddr__msg[3];
	assign fu__to_mem_raddr__rdy[3] = to_mem_raddr__rdy[0+:1];
	assign to_mem_raddr__val[0+:1] = fu__to_mem_raddr__val[3];
	assign fu__from_mem_rdata__msg[3] = from_mem_rdata__msg[0+:19];
	assign from_mem_rdata__rdy[0+:1] = fu__from_mem_rdata__rdy[3];
	assign fu__from_mem_rdata__val[3] = from_mem_rdata__val[0+:1];
	assign to_mem_waddr__msg[0+:8] = fu__to_mem_waddr__msg[3];
	assign fu__to_mem_waddr__rdy[3] = to_mem_waddr__rdy[0+:1];
	assign to_mem_waddr__val[0+:1] = fu__to_mem_waddr__val[3];
	assign to_mem_wdata__msg[0+:19] = fu__to_mem_wdata__msg[3];
	assign fu__to_mem_wdata__rdy[3] = to_mem_wdata__rdy[0+:1];
	assign to_mem_wdata__val[0+:1] = fu__to_mem_wdata__val[3];
	assign fu__clear[3] = clear[0+:1];
	assign is_composite_out = is_composite;
	assign conn_src_data_0 = fu__send_out__msg[0][19+:19];
	assign conn_src_val_0 = fu__send_out__val[0][1+:1];
	assign conn_src_data_1 = fu__send_out__msg[0][19+:19];
	assign conn_src_val_1 = fu__send_out__val[0][1+:1];
	assign conn_src_data_2 = fu__send_out__msg[1][19+:19];
	assign conn_src_val_2 = fu__send_out__val[1][1+:1];
	initial _sv2v_0 = 0;
endmodule
module CompRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_one = 19'h00008;
	localparam [18:0] const_zero = 19'h00000;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [0:0] __const__latency_at_proceed_latency = 1'd1;
	localparam [2:0] __const__num_inports_at_read_reg = 3'd4;
	localparam [1:0] __const__num_outports_at_read_reg = 2'd2;
	localparam [6:0] __const__OPT_EQ = 7'd14;
	localparam [6:0] __const__OPT_NE = 7'd45;
	localparam [6:0] __const__OPT_EQ_CONST = 7'd33;
	localparam [6:0] __const__OPT_NE_CONST = 7'd46;
	localparam [6:0] __const__OPT_LT = 7'd60;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [0:0] latency;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : read_reg
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_read_reg; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_read_reg; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if ((recv_opt__msg[142-:7] == __const__OPT_EQ) | (recv_opt__msg[142-:7] == __const__OPT_NE)) begin
				if ((recv_opt__msg[142-:7] == __const__OPT_EQ) & (recv_in__msg[((3 - in0_idx) * 19) + 18-:16] == recv_in__msg[((3 - in1_idx) * 19) + 18-:16]))
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = const_one;
				else if ((recv_opt__msg[142-:7] == __const__OPT_NE) & (recv_in__msg[((3 - in0_idx) * 19) + 18-:16] != recv_in__msg[((3 - in1_idx) * 19) + 18-:16]))
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = const_one;
				else
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = const_zero;
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if ((recv_opt__msg[142-:7] == __const__OPT_EQ_CONST) | (recv_opt__msg[142-:7] == __const__OPT_NE_CONST)) begin
				if ((recv_opt__msg[142-:7] == __const__OPT_EQ_CONST) & (recv_in__msg[((3 - in0_idx) * 19) + 18-:16] == recv_const__msg[18-:16]))
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = const_one;
				else if ((recv_opt__msg[142-:7] == __const__OPT_NE_CONST) & (recv_in__msg[((3 - in0_idx) * 19) + 18-:16] != recv_const__msg[18-:16]))
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = const_one;
				else
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = const_zero;
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = recv_in__msg[((3 - in0_idx) * 19) + 2] & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_const__val;
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_const__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_LT) begin
				if (recv_in__msg[((3 - in0_idx) * 19) + 18-:16] < recv_in__msg[((3 - in1_idx) * 19) + 18-:16])
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = const_one;
				else
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = const_zero;
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_read_reg; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : proceed_latency
		if (recv_opt__msg[142-:7] == __const__OPT_START)
			latency <= 1'd0;
		else if (latency == (__const__latency_at_proceed_latency - 1'd1))
			latency <= 1'd0;
		else
			latency <= latency + 1'd1;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign vector_factor_power = 3'd0;
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	initial _sv2v_0 = 0;
endmodule
module TemplateRTL__4e9cc4545b7dc699 (
	clear,
	clk,
	ctrl_addr_inport,
	is_composite_out,
	prologue_count_inport,
	reset,
	tile_id,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	recv_pkt_from_controller__msg,
	recv_pkt_from_controller__rdy,
	recv_pkt_from_controller__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [2:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	output wire [0:0] is_composite_out;
	input wire [2:0] prologue_count_inport;
	input wire [0:0] reset;
	input wire [4:0] tile_id;
	input wire [56:0] from_mem_rdata__msg;
	output wire [2:0] from_mem_rdata__rdy;
	input wire [2:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	input wire [204:0] recv_pkt_from_controller__msg;
	output reg [0:0] recv_pkt_from_controller__rdy;
	input wire [0:0] recv_pkt_from_controller__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output wire [23:0] to_mem_raddr__msg;
	input wire [2:0] to_mem_raddr__rdy;
	output wire [2:0] to_mem_raddr__val;
	output wire [23:0] to_mem_waddr__msg;
	input wire [2:0] to_mem_waddr__rdy;
	output wire [2:0] to_mem_waddr__val;
	output wire [56:0] to_mem_wdata__msg;
	input wire [2:0] to_mem_wdata__rdy;
	output wire [2:0] to_mem_wdata__val;
	reg [0:0] all_stage_fus_done;
	wire [18:0] conn_src_data_0;
	wire [18:0] conn_src_data_1;
	wire [0:0] conn_src_val_0;
	wire [0:0] conn_src_val_1;
	reg [2:0] fu_recv_const_rdy_vector;
	reg [2:0] fu_recv_in_rdy_vector [0:3];
	reg [2:0] fu_recv_opt_rdy_vector;
	reg [0:0] fu_stage_rdy [0:2];
	reg [18:0] inter_fu_data [0:1];
	reg [0:0] inter_fu_valid [0:1];
	reg [0:0] is_composite;
	reg [6:0] pattern_reg;
	reg [2:0] recv_from_controller_rdy_vector;
	reg [1:0] stage_reg;
	wire [0:0] fu__clear [0:2];
	wire [0:0] fu__clk [0:2];
	reg [3:0] fu__ctrl_addr_inport [0:2];
	wire [0:0] fu__reset [0:2];
	wire [18:0] fu__from_mem_rdata__msg [0:2];
	wire [0:0] fu__from_mem_rdata__rdy [0:2];
	wire [0:0] fu__from_mem_rdata__val [0:2];
	reg [18:0] fu__recv_const__msg [0:2];
	wire [0:0] fu__recv_const__rdy [0:2];
	reg [0:0] fu__recv_const__val [0:2];
	reg [179:0] fu__recv_from_ctrl_mem__msg [0:2];
	wire [0:0] fu__recv_from_ctrl_mem__rdy [0:2];
	reg [0:0] fu__recv_from_ctrl_mem__val [0:2];
	reg [75:0] fu__recv_in__msg [0:2];
	wire [3:0] fu__recv_in__rdy [0:2];
	reg [3:0] fu__recv_in__val [0:2];
	reg [142:0] fu__recv_opt__msg [0:2];
	wire [0:0] fu__recv_opt__rdy [0:2];
	reg [0:0] fu__recv_opt__val [0:2];
	wire [37:0] fu__send_out__msg [0:2];
	reg [1:0] fu__send_out__rdy [0:2];
	wire [1:0] fu__send_out__val [0:2];
	wire [179:0] fu__send_to_ctrl_mem__msg [0:2];
	reg [0:0] fu__send_to_ctrl_mem__rdy [0:2];
	wire [0:0] fu__send_to_ctrl_mem__val [0:2];
	wire [7:0] fu__to_mem_raddr__msg [0:2];
	wire [0:0] fu__to_mem_raddr__rdy [0:2];
	wire [0:0] fu__to_mem_raddr__val [0:2];
	wire [7:0] fu__to_mem_waddr__msg [0:2];
	wire [0:0] fu__to_mem_waddr__rdy [0:2];
	wire [0:0] fu__to_mem_waddr__val [0:2];
	wire [18:0] fu__to_mem_wdata__msg [0:2];
	wire [0:0] fu__to_mem_wdata__rdy [0:2];
	wire [0:0] fu__to_mem_wdata__val [0:2];
	CompRTL__60c2e142eb4f83a5 fu__0(
		.clear(fu__clear[0]),
		.clk(fu__clk[0]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[0]),
		.reset(fu__reset[0]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[0]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[0]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[0]),
		.recv_const__msg(fu__recv_const__msg[0]),
		.recv_const__rdy(fu__recv_const__rdy[0]),
		.recv_const__val(fu__recv_const__val[0]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[0]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[0]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[0]),
		.recv_in__msg(fu__recv_in__msg[0]),
		.recv_in__rdy(fu__recv_in__rdy[0]),
		.recv_in__val(fu__recv_in__val[0]),
		.recv_opt__msg(fu__recv_opt__msg[0]),
		.recv_opt__rdy(fu__recv_opt__rdy[0]),
		.recv_opt__val(fu__recv_opt__val[0]),
		.send_out__msg(fu__send_out__msg[0]),
		.send_out__rdy(fu__send_out__rdy[0]),
		.send_out__val(fu__send_out__val[0]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[0]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[0]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[0]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[0]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[0]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[0]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[0]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[0]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[0]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[0]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[0]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[0])
	);
	GrantRTL__60c2e142eb4f83a5 fu__1(
		.clear(fu__clear[1]),
		.clk(fu__clk[1]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[1]),
		.reset(fu__reset[1]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[1]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[1]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[1]),
		.recv_const__msg(fu__recv_const__msg[1]),
		.recv_const__rdy(fu__recv_const__rdy[1]),
		.recv_const__val(fu__recv_const__val[1]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[1]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[1]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[1]),
		.recv_in__msg(fu__recv_in__msg[1]),
		.recv_in__rdy(fu__recv_in__rdy[1]),
		.recv_in__val(fu__recv_in__val[1]),
		.recv_opt__msg(fu__recv_opt__msg[1]),
		.recv_opt__rdy(fu__recv_opt__rdy[1]),
		.recv_opt__val(fu__recv_opt__val[1]),
		.send_out__msg(fu__send_out__msg[1]),
		.send_out__rdy(fu__send_out__rdy[1]),
		.send_out__val(fu__send_out__val[1]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[1]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[1]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[1]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[1]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[1]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[1]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[1]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[1]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[1]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[1]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[1]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[1])
	);
	GrantRTL__60c2e142eb4f83a5 fu__2(
		.clear(fu__clear[2]),
		.clk(fu__clk[2]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[2]),
		.reset(fu__reset[2]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[2]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[2]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[2]),
		.recv_const__msg(fu__recv_const__msg[2]),
		.recv_const__rdy(fu__recv_const__rdy[2]),
		.recv_const__val(fu__recv_const__val[2]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[2]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[2]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[2]),
		.recv_in__msg(fu__recv_in__msg[2]),
		.recv_in__rdy(fu__recv_in__rdy[2]),
		.recv_in__val(fu__recv_in__val[2]),
		.recv_opt__msg(fu__recv_opt__msg[2]),
		.recv_opt__rdy(fu__recv_opt__rdy[2]),
		.recv_opt__val(fu__recv_opt__val[2]),
		.send_out__msg(fu__send_out__msg[2]),
		.send_out__rdy(fu__send_out__rdy[2]),
		.send_out__val(fu__send_out__val[2]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[2]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[2]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[2]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[2]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[2]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[2]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[2]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[2]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[2]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[2]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[2]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[2])
	);
	reg [0:0] __tmpvar__fsm_seq_t1_is_comp;
	reg [0:0] __tmpvar__fsm_seq_t1_is_last;
	reg [0:0] __tmpvar__comb_logic_t1_is_single;
	always @(*) begin : comb_logic_t1
		if (_sv2v_0)
			;
		send_out__val[(1 - 1'd0) + 0+:1] = 1'd0;
		send_out__msg[((1 - 1'd0) + 0) * 19+:19] = 19'h00000;
		send_out__val[(1 - 1'd1) + 0+:1] = 1'd0;
		send_out__msg[((1 - 1'd1) + 0) * 19+:19] = 19'h00000;
		fu__recv_opt__msg[2'd0] = recv_opt__msg;
		fu__recv_opt__val[2'd0] = 1'd0;
		fu__recv_const__msg[2'd0] = recv_const__msg;
		fu__recv_const__val[2'd0] = recv_const__val;
		fu_recv_const_rdy_vector[2'd0] = fu__recv_const__rdy[2'd0];
		fu_recv_opt_rdy_vector[2'd0] = 1'd0;
		fu_stage_rdy[2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd0] = 1'd0;
		fu__send_out__rdy[2'd0][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd0][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		fu__recv_opt__msg[2'd1] = recv_opt__msg;
		fu__recv_opt__val[2'd1] = 1'd0;
		fu__recv_const__msg[2'd1] = recv_const__msg;
		fu__recv_const__val[2'd1] = recv_const__val;
		fu_recv_const_rdy_vector[2'd1] = fu__recv_const__rdy[2'd1];
		fu_recv_opt_rdy_vector[2'd1] = 1'd0;
		fu_stage_rdy[2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd1] = 1'd0;
		fu__send_out__rdy[2'd1][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd1][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		fu__recv_opt__msg[2'd2] = recv_opt__msg;
		fu__recv_opt__val[2'd2] = 1'd0;
		fu__recv_const__msg[2'd2] = recv_const__msg;
		fu__recv_const__val[2'd2] = recv_const__val;
		fu_recv_const_rdy_vector[2'd2] = fu__recv_const__rdy[2'd2];
		fu_recv_opt_rdy_vector[2'd2] = 1'd0;
		fu_stage_rdy[2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd2] = 1'd0;
		fu__send_out__rdy[2'd2][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd2][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		recv_in__rdy[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		all_stage_fus_done = 1'd0;
		__tmpvar__comb_logic_t1_is_single = 1'd0;
		if ((~is_composite & recv_opt__val) & (prologue_count_inport == 3'd0)) begin
			__tmpvar__comb_logic_t1_is_single = 1'd1;
			if (recv_opt__msg[142-:7] == 7'd91)
				__tmpvar__comb_logic_t1_is_single = 1'd0;
			if (recv_opt__msg[142-:7] == 7'd92)
				__tmpvar__comb_logic_t1_is_single = 1'd0;
			if (__tmpvar__comb_logic_t1_is_single) begin
				fu__recv_opt__val[2'd0] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd0] = fu__recv_opt__rdy[2'd0];
				fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
				fu__recv_opt__val[2'd1] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd1] = fu__recv_opt__rdy[2'd1];
				fu_recv_in_rdy_vector[2'd0][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
				fu__recv_opt__val[2'd2] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd2] = fu__recv_opt__rdy[2'd2];
				fu_recv_in_rdy_vector[2'd0][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd3) + 0+:1];
				recv_opt__rdy = |fu_recv_opt_rdy_vector;
				if (fu__send_out__val[2'd0][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd0][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd0][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd0][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd0][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd0][(1 - 1'd1) + 0+:1];
				end
				if (fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd1][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd1) + 0+:1];
				end
				if (fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd2][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd1) + 0+:1];
				end
			end
		end
		else if (is_composite) begin
			if (pattern_reg == 7'd91) begin
				if (stage_reg == 2'd0) begin
					fu__recv_opt__val[2'd0] = 1'd1;
					fu__recv_opt__msg[2'd0] = recv_opt__msg;
					fu__recv_opt__msg[2'd0][142-:7] = 7'd14;
					fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
					fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd0] = fu__recv_opt__rdy[2'd0];
					all_stage_fus_done = fu_stage_rdy[2'd0];
				end
				if (stage_reg == 2'd1) begin
					fu__recv_opt__val[2'd1] = 1'd1;
					fu__recv_opt__msg[2'd1] = recv_opt__msg;
					fu__recv_opt__msg[2'd1][142-:7] = 7'd16;
					fu__recv_in__msg[2'd1][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[1'd0];
					fu__recv_in__val[2'd1][(3 - 2'd0) + 0+:1] = inter_fu_valid[1'd0];
					fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd1] = fu__recv_opt__rdy[2'd1];
					fu__recv_opt__val[2'd2] = 1'd1;
					fu__recv_opt__msg[2'd2] = recv_opt__msg;
					fu__recv_opt__msg[2'd2][142-:7] = 7'd16;
					fu__recv_in__msg[2'd2][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[1'd1];
					fu__recv_in__val[2'd2][(3 - 2'd0) + 0+:1] = inter_fu_valid[1'd1];
					fu_recv_in_rdy_vector[2'd1][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd2] = fu__recv_opt__rdy[2'd2];
					all_stage_fus_done = fu_stage_rdy[2'd1] & fu_stage_rdy[2'd2];
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1];
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1];
					recv_opt__rdy = fu_stage_rdy[2'd1] & fu_stage_rdy[2'd2];
				end
			end
			if (pattern_reg == 7'd92) begin
				if (stage_reg == 2'd0) begin
					fu__recv_opt__val[2'd0] = 1'd1;
					fu__recv_opt__msg[2'd0] = recv_opt__msg;
					fu__recv_opt__msg[2'd0][142-:7] = 7'd14;
					fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
					fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd0] = fu__recv_opt__rdy[2'd0];
					all_stage_fus_done = fu_stage_rdy[2'd0];
				end
				if (stage_reg == 2'd1) begin
					fu__recv_opt__val[2'd1] = 1'd1;
					fu__recv_opt__msg[2'd1] = recv_opt__msg;
					fu__recv_opt__msg[2'd1][142-:7] = 7'd16;
					fu__recv_in__msg[2'd1][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[1'd0];
					fu__recv_in__val[2'd1][(3 - 2'd0) + 0+:1] = inter_fu_valid[1'd0];
					fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd1] = fu__recv_opt__rdy[2'd1];
					all_stage_fus_done = fu_stage_rdy[2'd1];
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1];
					recv_opt__rdy = fu_stage_rdy[2'd1];
				end
			end
		end
		recv_in__rdy[(3 - 2'd0) + 0+:1] = |fu_recv_in_rdy_vector[2'd0];
		recv_in__rdy[(3 - 2'd1) + 0+:1] = |fu_recv_in_rdy_vector[2'd1];
		recv_in__rdy[(3 - 2'd2) + 0+:1] = |fu_recv_in_rdy_vector[2'd2];
		recv_in__rdy[(3 - 2'd3) + 0+:1] = |fu_recv_in_rdy_vector[2'd3];
		recv_const__rdy = |fu_recv_const_rdy_vector;
		if (prologue_count_inport != 3'd0)
			recv_opt__rdy = 1'd1;
	end
	always @(*) begin : connect_to_controller_t1
		if (_sv2v_0)
			;
		fu__recv_from_ctrl_mem__msg[2'd0] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd0] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd0] = fu__recv_from_ctrl_mem__rdy[2'd0];
		fu__recv_from_ctrl_mem__msg[2'd1] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd1] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd1] = fu__recv_from_ctrl_mem__rdy[2'd1];
		fu__recv_from_ctrl_mem__msg[2'd2] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd2] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd2] = fu__recv_from_ctrl_mem__rdy[2'd2];
		recv_from_ctrl_mem__rdy = |recv_from_controller_rdy_vector;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		send_to_ctrl_mem__val = 1'd0;
		if (fu__send_to_ctrl_mem__val[2'd0]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd0];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd0];
		end
		fu__send_to_ctrl_mem__rdy[2'd0] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd0] = ctrl_addr_inport;
		if (fu__send_to_ctrl_mem__val[2'd1]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd1];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd1];
		end
		fu__send_to_ctrl_mem__rdy[2'd1] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd1] = ctrl_addr_inport;
		if (fu__send_to_ctrl_mem__val[2'd2]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd2];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd2];
		end
		fu__send_to_ctrl_mem__rdy[2'd2] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd2] = ctrl_addr_inport;
	end
	always @(*) begin : ground_streaming_t1
		if (_sv2v_0)
			;
		recv_pkt_from_controller__rdy = 1'd0;
	end
	always @(posedge clk) begin : fsm_seq_t1
		if (reset) begin
			stage_reg <= 2'd0;
			pattern_reg <= 7'd0;
			is_composite <= 1'd0;
			inter_fu_data[1'd0] <= 19'h00000;
			inter_fu_valid[1'd0] <= 1'd0;
			inter_fu_data[1'd1] <= 19'h00000;
			inter_fu_valid[1'd1] <= 1'd0;
		end
		else if (~is_composite) begin
			if (recv_opt__val & (prologue_count_inport == 3'd0)) begin
				__tmpvar__fsm_seq_t1_is_comp = 1'd0;
				if (recv_opt__msg[142-:7] == 7'd91)
					__tmpvar__fsm_seq_t1_is_comp = 1'd1;
				if (recv_opt__msg[142-:7] == 7'd92)
					__tmpvar__fsm_seq_t1_is_comp = 1'd1;
				if (__tmpvar__fsm_seq_t1_is_comp) begin
					is_composite <= 1'd1;
					pattern_reg <= recv_opt__msg[142-:7];
					stage_reg <= 2'd0;
					inter_fu_valid[1'd0] <= 1'd0;
					inter_fu_valid[1'd1] <= 1'd0;
				end
			end
		end
		else if (all_stage_fus_done) begin
			if (conn_src_val_0) begin
				inter_fu_data[1'd0] <= conn_src_data_0;
				inter_fu_valid[1'd0] <= 1'd1;
			end
			if (conn_src_val_1) begin
				inter_fu_data[1'd1] <= conn_src_data_1;
				inter_fu_valid[1'd1] <= 1'd1;
			end
			__tmpvar__fsm_seq_t1_is_last = 1'd0;
			if (pattern_reg == 7'd91) begin
				if (stage_reg == 2'd1)
					__tmpvar__fsm_seq_t1_is_last = 1'd1;
			end
			if (pattern_reg == 7'd92) begin
				if (stage_reg == 2'd1)
					__tmpvar__fsm_seq_t1_is_last = 1'd1;
			end
			if (__tmpvar__fsm_seq_t1_is_last) begin
				is_composite <= 1'd0;
				stage_reg <= 2'd0;
				inter_fu_valid[1'd0] <= 1'd0;
				inter_fu_valid[1'd1] <= 1'd0;
			end
			else
				stage_reg <= stage_reg + 2'd1;
		end
	end
	assign fu__clk[0] = clk;
	assign fu__reset[0] = reset;
	assign fu__clk[1] = clk;
	assign fu__reset[1] = reset;
	assign fu__clk[2] = clk;
	assign fu__reset[2] = reset;
	assign to_mem_raddr__msg[16+:8] = fu__to_mem_raddr__msg[0];
	assign fu__to_mem_raddr__rdy[0] = to_mem_raddr__rdy[2+:1];
	assign to_mem_raddr__val[2+:1] = fu__to_mem_raddr__val[0];
	assign fu__from_mem_rdata__msg[0] = from_mem_rdata__msg[38+:19];
	assign from_mem_rdata__rdy[2+:1] = fu__from_mem_rdata__rdy[0];
	assign fu__from_mem_rdata__val[0] = from_mem_rdata__val[2+:1];
	assign to_mem_waddr__msg[16+:8] = fu__to_mem_waddr__msg[0];
	assign fu__to_mem_waddr__rdy[0] = to_mem_waddr__rdy[2+:1];
	assign to_mem_waddr__val[2+:1] = fu__to_mem_waddr__val[0];
	assign to_mem_wdata__msg[38+:19] = fu__to_mem_wdata__msg[0];
	assign fu__to_mem_wdata__rdy[0] = to_mem_wdata__rdy[2+:1];
	assign to_mem_wdata__val[2+:1] = fu__to_mem_wdata__val[0];
	assign fu__clear[0] = clear[2+:1];
	assign to_mem_raddr__msg[8+:8] = fu__to_mem_raddr__msg[1];
	assign fu__to_mem_raddr__rdy[1] = to_mem_raddr__rdy[1+:1];
	assign to_mem_raddr__val[1+:1] = fu__to_mem_raddr__val[1];
	assign fu__from_mem_rdata__msg[1] = from_mem_rdata__msg[19+:19];
	assign from_mem_rdata__rdy[1+:1] = fu__from_mem_rdata__rdy[1];
	assign fu__from_mem_rdata__val[1] = from_mem_rdata__val[1+:1];
	assign to_mem_waddr__msg[8+:8] = fu__to_mem_waddr__msg[1];
	assign fu__to_mem_waddr__rdy[1] = to_mem_waddr__rdy[1+:1];
	assign to_mem_waddr__val[1+:1] = fu__to_mem_waddr__val[1];
	assign to_mem_wdata__msg[19+:19] = fu__to_mem_wdata__msg[1];
	assign fu__to_mem_wdata__rdy[1] = to_mem_wdata__rdy[1+:1];
	assign to_mem_wdata__val[1+:1] = fu__to_mem_wdata__val[1];
	assign fu__clear[1] = clear[1+:1];
	assign to_mem_raddr__msg[0+:8] = fu__to_mem_raddr__msg[2];
	assign fu__to_mem_raddr__rdy[2] = to_mem_raddr__rdy[0+:1];
	assign to_mem_raddr__val[0+:1] = fu__to_mem_raddr__val[2];
	assign fu__from_mem_rdata__msg[2] = from_mem_rdata__msg[0+:19];
	assign from_mem_rdata__rdy[0+:1] = fu__from_mem_rdata__rdy[2];
	assign fu__from_mem_rdata__val[2] = from_mem_rdata__val[0+:1];
	assign to_mem_waddr__msg[0+:8] = fu__to_mem_waddr__msg[2];
	assign fu__to_mem_waddr__rdy[2] = to_mem_waddr__rdy[0+:1];
	assign to_mem_waddr__val[0+:1] = fu__to_mem_waddr__val[2];
	assign to_mem_wdata__msg[0+:19] = fu__to_mem_wdata__msg[2];
	assign fu__to_mem_wdata__rdy[2] = to_mem_wdata__rdy[0+:1];
	assign to_mem_wdata__val[0+:1] = fu__to_mem_wdata__val[2];
	assign fu__clear[2] = clear[0+:1];
	assign is_composite_out = is_composite;
	assign conn_src_data_0 = fu__send_out__msg[0][19+:19];
	assign conn_src_val_0 = fu__send_out__val[0][1+:1];
	assign conn_src_data_1 = fu__send_out__msg[0][19+:19];
	assign conn_src_val_1 = fu__send_out__val[0][1+:1];
	initial _sv2v_0 = 0;
endmodule
module TemplateRTL__76255f6ba1796d6a (
	clear,
	clk,
	ctrl_addr_inport,
	is_composite_out,
	prologue_count_inport,
	reset,
	tile_id,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	recv_pkt_from_controller__msg,
	recv_pkt_from_controller__rdy,
	recv_pkt_from_controller__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [2:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	output wire [0:0] is_composite_out;
	input wire [2:0] prologue_count_inport;
	input wire [0:0] reset;
	input wire [4:0] tile_id;
	input wire [56:0] from_mem_rdata__msg;
	output wire [2:0] from_mem_rdata__rdy;
	input wire [2:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	input wire [204:0] recv_pkt_from_controller__msg;
	output reg [0:0] recv_pkt_from_controller__rdy;
	input wire [0:0] recv_pkt_from_controller__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output wire [23:0] to_mem_raddr__msg;
	input wire [2:0] to_mem_raddr__rdy;
	output wire [2:0] to_mem_raddr__val;
	output wire [23:0] to_mem_waddr__msg;
	input wire [2:0] to_mem_waddr__rdy;
	output wire [2:0] to_mem_waddr__val;
	output wire [56:0] to_mem_wdata__msg;
	input wire [2:0] to_mem_wdata__rdy;
	output wire [2:0] to_mem_wdata__val;
	reg [0:0] all_stage_fus_done;
	wire [18:0] conn_src_data_0;
	wire [18:0] conn_src_data_1;
	wire [0:0] conn_src_val_0;
	wire [0:0] conn_src_val_1;
	reg [2:0] fu_recv_const_rdy_vector;
	reg [2:0] fu_recv_in_rdy_vector [0:3];
	reg [2:0] fu_recv_opt_rdy_vector;
	reg [0:0] fu_stage_rdy [0:2];
	reg [18:0] inter_fu_data [0:1];
	reg [0:0] inter_fu_valid [0:1];
	reg [0:0] is_composite;
	reg [6:0] pattern_reg;
	reg [2:0] recv_from_controller_rdy_vector;
	reg [1:0] stage_reg;
	wire [0:0] fu__clear [0:2];
	wire [0:0] fu__clk [0:2];
	reg [3:0] fu__ctrl_addr_inport [0:2];
	wire [0:0] fu__reset [0:2];
	wire [18:0] fu__from_mem_rdata__msg [0:2];
	wire [0:0] fu__from_mem_rdata__rdy [0:2];
	wire [0:0] fu__from_mem_rdata__val [0:2];
	reg [18:0] fu__recv_const__msg [0:2];
	wire [0:0] fu__recv_const__rdy [0:2];
	reg [0:0] fu__recv_const__val [0:2];
	reg [179:0] fu__recv_from_ctrl_mem__msg [0:2];
	wire [0:0] fu__recv_from_ctrl_mem__rdy [0:2];
	reg [0:0] fu__recv_from_ctrl_mem__val [0:2];
	reg [75:0] fu__recv_in__msg [0:2];
	wire [3:0] fu__recv_in__rdy [0:2];
	reg [3:0] fu__recv_in__val [0:2];
	reg [142:0] fu__recv_opt__msg [0:2];
	wire [0:0] fu__recv_opt__rdy [0:2];
	reg [0:0] fu__recv_opt__val [0:2];
	wire [37:0] fu__send_out__msg [0:2];
	reg [1:0] fu__send_out__rdy [0:2];
	wire [1:0] fu__send_out__val [0:2];
	wire [179:0] fu__send_to_ctrl_mem__msg [0:2];
	reg [0:0] fu__send_to_ctrl_mem__rdy [0:2];
	wire [0:0] fu__send_to_ctrl_mem__val [0:2];
	wire [7:0] fu__to_mem_raddr__msg [0:2];
	wire [0:0] fu__to_mem_raddr__rdy [0:2];
	wire [0:0] fu__to_mem_raddr__val [0:2];
	wire [7:0] fu__to_mem_waddr__msg [0:2];
	wire [0:0] fu__to_mem_waddr__rdy [0:2];
	wire [0:0] fu__to_mem_waddr__val [0:2];
	wire [18:0] fu__to_mem_wdata__msg [0:2];
	wire [0:0] fu__to_mem_wdata__rdy [0:2];
	wire [0:0] fu__to_mem_wdata__val [0:2];
	GrantRTL__60c2e142eb4f83a5 fu__0(
		.clear(fu__clear[0]),
		.clk(fu__clk[0]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[0]),
		.reset(fu__reset[0]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[0]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[0]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[0]),
		.recv_const__msg(fu__recv_const__msg[0]),
		.recv_const__rdy(fu__recv_const__rdy[0]),
		.recv_const__val(fu__recv_const__val[0]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[0]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[0]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[0]),
		.recv_in__msg(fu__recv_in__msg[0]),
		.recv_in__rdy(fu__recv_in__rdy[0]),
		.recv_in__val(fu__recv_in__val[0]),
		.recv_opt__msg(fu__recv_opt__msg[0]),
		.recv_opt__rdy(fu__recv_opt__rdy[0]),
		.recv_opt__val(fu__recv_opt__val[0]),
		.send_out__msg(fu__send_out__msg[0]),
		.send_out__rdy(fu__send_out__rdy[0]),
		.send_out__val(fu__send_out__val[0]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[0]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[0]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[0]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[0]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[0]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[0]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[0]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[0]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[0]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[0]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[0]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[0])
	);
	PhiRTL__60c2e142eb4f83a5 fu__1(
		.clear(fu__clear[1]),
		.clk(fu__clk[1]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[1]),
		.reset(fu__reset[1]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[1]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[1]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[1]),
		.recv_const__msg(fu__recv_const__msg[1]),
		.recv_const__rdy(fu__recv_const__rdy[1]),
		.recv_const__val(fu__recv_const__val[1]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[1]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[1]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[1]),
		.recv_in__msg(fu__recv_in__msg[1]),
		.recv_in__rdy(fu__recv_in__rdy[1]),
		.recv_in__val(fu__recv_in__val[1]),
		.recv_opt__msg(fu__recv_opt__msg[1]),
		.recv_opt__rdy(fu__recv_opt__rdy[1]),
		.recv_opt__val(fu__recv_opt__val[1]),
		.send_out__msg(fu__send_out__msg[1]),
		.send_out__rdy(fu__send_out__rdy[1]),
		.send_out__val(fu__send_out__val[1]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[1]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[1]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[1]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[1]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[1]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[1]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[1]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[1]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[1]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[1]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[1]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[1])
	);
	PhiRTL__60c2e142eb4f83a5 fu__2(
		.clear(fu__clear[2]),
		.clk(fu__clk[2]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[2]),
		.reset(fu__reset[2]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[2]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[2]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[2]),
		.recv_const__msg(fu__recv_const__msg[2]),
		.recv_const__rdy(fu__recv_const__rdy[2]),
		.recv_const__val(fu__recv_const__val[2]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[2]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[2]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[2]),
		.recv_in__msg(fu__recv_in__msg[2]),
		.recv_in__rdy(fu__recv_in__rdy[2]),
		.recv_in__val(fu__recv_in__val[2]),
		.recv_opt__msg(fu__recv_opt__msg[2]),
		.recv_opt__rdy(fu__recv_opt__rdy[2]),
		.recv_opt__val(fu__recv_opt__val[2]),
		.send_out__msg(fu__send_out__msg[2]),
		.send_out__rdy(fu__send_out__rdy[2]),
		.send_out__val(fu__send_out__val[2]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[2]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[2]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[2]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[2]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[2]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[2]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[2]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[2]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[2]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[2]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[2]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[2])
	);
	reg [0:0] __tmpvar__fsm_seq_t2_is_comp;
	reg [0:0] __tmpvar__fsm_seq_t2_is_last;
	reg [0:0] __tmpvar__comb_logic_t2_is_single;
	always @(*) begin : comb_logic_t2
		if (_sv2v_0)
			;
		send_out__val[(1 - 1'd0) + 0+:1] = 1'd0;
		send_out__msg[((1 - 1'd0) + 0) * 19+:19] = 19'h00000;
		send_out__val[(1 - 1'd1) + 0+:1] = 1'd0;
		send_out__msg[((1 - 1'd1) + 0) * 19+:19] = 19'h00000;
		fu__recv_opt__msg[2'd0] = recv_opt__msg;
		fu__recv_opt__val[2'd0] = 1'd0;
		fu__recv_const__msg[2'd0] = recv_const__msg;
		fu__recv_const__val[2'd0] = recv_const__val;
		fu_recv_const_rdy_vector[2'd0] = fu__recv_const__rdy[2'd0];
		fu_recv_opt_rdy_vector[2'd0] = 1'd0;
		fu_stage_rdy[2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd0] = 1'd0;
		fu__send_out__rdy[2'd0][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd0][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		fu__recv_opt__msg[2'd1] = recv_opt__msg;
		fu__recv_opt__val[2'd1] = 1'd0;
		fu__recv_const__msg[2'd1] = recv_const__msg;
		fu__recv_const__val[2'd1] = recv_const__val;
		fu_recv_const_rdy_vector[2'd1] = fu__recv_const__rdy[2'd1];
		fu_recv_opt_rdy_vector[2'd1] = 1'd0;
		fu_stage_rdy[2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd1] = 1'd0;
		fu__send_out__rdy[2'd1][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd1][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		fu__recv_opt__msg[2'd2] = recv_opt__msg;
		fu__recv_opt__val[2'd2] = 1'd0;
		fu__recv_const__msg[2'd2] = recv_const__msg;
		fu__recv_const__val[2'd2] = recv_const__val;
		fu_recv_const_rdy_vector[2'd2] = fu__recv_const__rdy[2'd2];
		fu_recv_opt_rdy_vector[2'd2] = 1'd0;
		fu_stage_rdy[2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd2] = 1'd0;
		fu__send_out__rdy[2'd2][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd2][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		recv_in__rdy[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		all_stage_fus_done = 1'd0;
		__tmpvar__comb_logic_t2_is_single = 1'd0;
		if ((~is_composite & recv_opt__val) & (prologue_count_inport == 3'd0)) begin
			__tmpvar__comb_logic_t2_is_single = 1'd1;
			if (recv_opt__msg[142-:7] == 7'd93)
				__tmpvar__comb_logic_t2_is_single = 1'd0;
			if (recv_opt__msg[142-:7] == 7'd94)
				__tmpvar__comb_logic_t2_is_single = 1'd0;
			if (__tmpvar__comb_logic_t2_is_single) begin
				fu__recv_opt__val[2'd0] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd0] = fu__recv_opt__rdy[2'd0];
				fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
				fu__recv_opt__val[2'd1] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd1] = fu__recv_opt__rdy[2'd1];
				fu_recv_in_rdy_vector[2'd0][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
				fu__recv_opt__val[2'd2] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd2] = fu__recv_opt__rdy[2'd2];
				fu_recv_in_rdy_vector[2'd0][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd3) + 0+:1];
				recv_opt__rdy = |fu_recv_opt_rdy_vector;
				if (fu__send_out__val[2'd0][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd0][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd0][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd0][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd0][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd0][(1 - 1'd1) + 0+:1];
				end
				if (fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd1][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd1) + 0+:1];
				end
				if (fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd2][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd1) + 0+:1];
				end
			end
		end
		else if (is_composite) begin
			if (pattern_reg == 7'd93) begin
				if (stage_reg == 2'd0) begin
					fu__recv_opt__val[2'd0] = 1'd1;
					fu__recv_opt__msg[2'd0] = recv_opt__msg;
					fu__recv_opt__msg[2'd0][142-:7] = 7'd47;
					fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
					fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd0] = fu__recv_opt__rdy[2'd0];
					all_stage_fus_done = fu_stage_rdy[2'd0];
				end
				if (stage_reg == 2'd1) begin
					fu__recv_opt__val[2'd1] = 1'd1;
					fu__recv_opt__msg[2'd1] = recv_opt__msg;
					fu__recv_opt__msg[2'd1][142-:7] = 7'd84;
					fu__recv_in__msg[2'd1][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[1'd0];
					fu__recv_in__val[2'd1][(3 - 2'd0) + 0+:1] = inter_fu_valid[1'd0];
					fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd1] = fu__recv_opt__rdy[2'd1];
					all_stage_fus_done = fu_stage_rdy[2'd1];
				end
				if (stage_reg == 2'd2) begin
					fu__recv_opt__val[2'd2] = 1'd1;
					fu__recv_opt__msg[2'd2] = recv_opt__msg;
					fu__recv_opt__msg[2'd2][142-:7] = 7'd84;
					fu__recv_in__msg[2'd2][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[1'd1];
					fu__recv_in__val[2'd2][(3 - 2'd0) + 0+:1] = inter_fu_valid[1'd1];
					fu_recv_in_rdy_vector[2'd1][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd2] = fu__recv_opt__rdy[2'd2];
					all_stage_fus_done = fu_stage_rdy[2'd2];
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1];
					recv_opt__rdy = fu_stage_rdy[2'd2];
				end
			end
			if (pattern_reg == 7'd94) begin
				if (stage_reg == 2'd0) begin
					fu__recv_opt__val[2'd0] = 1'd1;
					fu__recv_opt__msg[2'd0] = recv_opt__msg;
					fu__recv_opt__msg[2'd0][142-:7] = 7'd47;
					fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
					fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd0] = fu__recv_opt__rdy[2'd0];
					all_stage_fus_done = fu_stage_rdy[2'd0];
				end
				if (stage_reg == 2'd1) begin
					fu__recv_opt__val[2'd1] = 1'd1;
					fu__recv_opt__msg[2'd1] = recv_opt__msg;
					fu__recv_opt__msg[2'd1][142-:7] = 7'd84;
					fu__recv_in__msg[2'd1][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[1'd0];
					fu__recv_in__val[2'd1][(3 - 2'd0) + 0+:1] = inter_fu_valid[1'd0];
					fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd1] = fu__recv_opt__rdy[2'd1];
					all_stage_fus_done = fu_stage_rdy[2'd1];
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1];
					recv_opt__rdy = fu_stage_rdy[2'd1];
				end
			end
		end
		recv_in__rdy[(3 - 2'd0) + 0+:1] = |fu_recv_in_rdy_vector[2'd0];
		recv_in__rdy[(3 - 2'd1) + 0+:1] = |fu_recv_in_rdy_vector[2'd1];
		recv_in__rdy[(3 - 2'd2) + 0+:1] = |fu_recv_in_rdy_vector[2'd2];
		recv_in__rdy[(3 - 2'd3) + 0+:1] = |fu_recv_in_rdy_vector[2'd3];
		recv_const__rdy = |fu_recv_const_rdy_vector;
		if (prologue_count_inport != 3'd0)
			recv_opt__rdy = 1'd1;
	end
	always @(*) begin : connect_to_controller_t2
		if (_sv2v_0)
			;
		fu__recv_from_ctrl_mem__msg[2'd0] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd0] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd0] = fu__recv_from_ctrl_mem__rdy[2'd0];
		fu__recv_from_ctrl_mem__msg[2'd1] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd1] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd1] = fu__recv_from_ctrl_mem__rdy[2'd1];
		fu__recv_from_ctrl_mem__msg[2'd2] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd2] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd2] = fu__recv_from_ctrl_mem__rdy[2'd2];
		recv_from_ctrl_mem__rdy = |recv_from_controller_rdy_vector;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		send_to_ctrl_mem__val = 1'd0;
		if (fu__send_to_ctrl_mem__val[2'd0]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd0];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd0];
		end
		fu__send_to_ctrl_mem__rdy[2'd0] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd0] = ctrl_addr_inport;
		if (fu__send_to_ctrl_mem__val[2'd1]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd1];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd1];
		end
		fu__send_to_ctrl_mem__rdy[2'd1] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd1] = ctrl_addr_inport;
		if (fu__send_to_ctrl_mem__val[2'd2]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd2];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd2];
		end
		fu__send_to_ctrl_mem__rdy[2'd2] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd2] = ctrl_addr_inport;
	end
	always @(*) begin : ground_streaming_t2
		if (_sv2v_0)
			;
		recv_pkt_from_controller__rdy = 1'd0;
	end
	always @(posedge clk) begin : fsm_seq_t2
		if (reset) begin
			stage_reg <= 2'd0;
			pattern_reg <= 7'd0;
			is_composite <= 1'd0;
			inter_fu_data[1'd0] <= 19'h00000;
			inter_fu_valid[1'd0] <= 1'd0;
			inter_fu_data[1'd1] <= 19'h00000;
			inter_fu_valid[1'd1] <= 1'd0;
		end
		else if (~is_composite) begin
			if (recv_opt__val & (prologue_count_inport == 3'd0)) begin
				__tmpvar__fsm_seq_t2_is_comp = 1'd0;
				if (recv_opt__msg[142-:7] == 7'd93)
					__tmpvar__fsm_seq_t2_is_comp = 1'd1;
				if (recv_opt__msg[142-:7] == 7'd94)
					__tmpvar__fsm_seq_t2_is_comp = 1'd1;
				if (__tmpvar__fsm_seq_t2_is_comp) begin
					is_composite <= 1'd1;
					pattern_reg <= recv_opt__msg[142-:7];
					stage_reg <= 2'd0;
					inter_fu_valid[1'd0] <= 1'd0;
					inter_fu_valid[1'd1] <= 1'd0;
				end
			end
		end
		else if (all_stage_fus_done) begin
			if (conn_src_val_0) begin
				inter_fu_data[1'd0] <= conn_src_data_0;
				inter_fu_valid[1'd0] <= 1'd1;
			end
			if (conn_src_val_1) begin
				inter_fu_data[1'd1] <= conn_src_data_1;
				inter_fu_valid[1'd1] <= 1'd1;
			end
			__tmpvar__fsm_seq_t2_is_last = 1'd0;
			if (pattern_reg == 7'd93) begin
				if (stage_reg == 2'd2)
					__tmpvar__fsm_seq_t2_is_last = 1'd1;
			end
			if (pattern_reg == 7'd94) begin
				if (stage_reg == 2'd1)
					__tmpvar__fsm_seq_t2_is_last = 1'd1;
			end
			if (__tmpvar__fsm_seq_t2_is_last) begin
				is_composite <= 1'd0;
				stage_reg <= 2'd0;
				inter_fu_valid[1'd0] <= 1'd0;
				inter_fu_valid[1'd1] <= 1'd0;
			end
			else
				stage_reg <= stage_reg + 2'd1;
		end
	end
	assign fu__clk[0] = clk;
	assign fu__reset[0] = reset;
	assign fu__clk[1] = clk;
	assign fu__reset[1] = reset;
	assign fu__clk[2] = clk;
	assign fu__reset[2] = reset;
	assign to_mem_raddr__msg[16+:8] = fu__to_mem_raddr__msg[0];
	assign fu__to_mem_raddr__rdy[0] = to_mem_raddr__rdy[2+:1];
	assign to_mem_raddr__val[2+:1] = fu__to_mem_raddr__val[0];
	assign fu__from_mem_rdata__msg[0] = from_mem_rdata__msg[38+:19];
	assign from_mem_rdata__rdy[2+:1] = fu__from_mem_rdata__rdy[0];
	assign fu__from_mem_rdata__val[0] = from_mem_rdata__val[2+:1];
	assign to_mem_waddr__msg[16+:8] = fu__to_mem_waddr__msg[0];
	assign fu__to_mem_waddr__rdy[0] = to_mem_waddr__rdy[2+:1];
	assign to_mem_waddr__val[2+:1] = fu__to_mem_waddr__val[0];
	assign to_mem_wdata__msg[38+:19] = fu__to_mem_wdata__msg[0];
	assign fu__to_mem_wdata__rdy[0] = to_mem_wdata__rdy[2+:1];
	assign to_mem_wdata__val[2+:1] = fu__to_mem_wdata__val[0];
	assign fu__clear[0] = clear[2+:1];
	assign to_mem_raddr__msg[8+:8] = fu__to_mem_raddr__msg[1];
	assign fu__to_mem_raddr__rdy[1] = to_mem_raddr__rdy[1+:1];
	assign to_mem_raddr__val[1+:1] = fu__to_mem_raddr__val[1];
	assign fu__from_mem_rdata__msg[1] = from_mem_rdata__msg[19+:19];
	assign from_mem_rdata__rdy[1+:1] = fu__from_mem_rdata__rdy[1];
	assign fu__from_mem_rdata__val[1] = from_mem_rdata__val[1+:1];
	assign to_mem_waddr__msg[8+:8] = fu__to_mem_waddr__msg[1];
	assign fu__to_mem_waddr__rdy[1] = to_mem_waddr__rdy[1+:1];
	assign to_mem_waddr__val[1+:1] = fu__to_mem_waddr__val[1];
	assign to_mem_wdata__msg[19+:19] = fu__to_mem_wdata__msg[1];
	assign fu__to_mem_wdata__rdy[1] = to_mem_wdata__rdy[1+:1];
	assign to_mem_wdata__val[1+:1] = fu__to_mem_wdata__val[1];
	assign fu__clear[1] = clear[1+:1];
	assign to_mem_raddr__msg[0+:8] = fu__to_mem_raddr__msg[2];
	assign fu__to_mem_raddr__rdy[2] = to_mem_raddr__rdy[0+:1];
	assign to_mem_raddr__val[0+:1] = fu__to_mem_raddr__val[2];
	assign fu__from_mem_rdata__msg[2] = from_mem_rdata__msg[0+:19];
	assign from_mem_rdata__rdy[0+:1] = fu__from_mem_rdata__rdy[2];
	assign fu__from_mem_rdata__val[2] = from_mem_rdata__val[0+:1];
	assign to_mem_waddr__msg[0+:8] = fu__to_mem_waddr__msg[2];
	assign fu__to_mem_waddr__rdy[2] = to_mem_waddr__rdy[0+:1];
	assign to_mem_waddr__val[0+:1] = fu__to_mem_waddr__val[2];
	assign to_mem_wdata__msg[0+:19] = fu__to_mem_wdata__msg[2];
	assign fu__to_mem_wdata__rdy[2] = to_mem_wdata__rdy[0+:1];
	assign to_mem_wdata__val[0+:1] = fu__to_mem_wdata__val[2];
	assign fu__clear[2] = clear[0+:1];
	assign is_composite_out = is_composite;
	assign conn_src_data_0 = fu__send_out__msg[0][19+:19];
	assign conn_src_val_0 = fu__send_out__val[0][1+:1];
	assign conn_src_data_1 = fu__send_out__msg[1][19+:19];
	assign conn_src_val_1 = fu__send_out__val[1][1+:1];
	initial _sv2v_0 = 0;
endmodule
module MultiTemplateRTL__e2562c566908f837 (
	clear,
	clk,
	ctrl_addr_inport,
	prologue_count_inport,
	reset,
	tile_id,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	recv_pkt_from_controller__msg,
	recv_pkt_from_controller__rdy,
	recv_pkt_from_controller__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [14:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [2:0] prologue_count_inport;
	input wire [0:0] reset;
	input wire [4:0] tile_id;
	input wire [284:0] from_mem_rdata__msg;
	output wire [14:0] from_mem_rdata__rdy;
	input wire [14:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	input wire [204:0] recv_pkt_from_controller__msg;
	output reg [0:0] recv_pkt_from_controller__rdy;
	input wire [0:0] recv_pkt_from_controller__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output wire [119:0] to_mem_raddr__msg;
	input wire [14:0] to_mem_raddr__rdy;
	output wire [14:0] to_mem_raddr__val;
	output wire [119:0] to_mem_waddr__msg;
	input wire [14:0] to_mem_waddr__rdy;
	output wire [14:0] to_mem_waddr__val;
	output wire [284:0] to_mem_wdata__msg;
	input wire [14:0] to_mem_wdata__rdy;
	output wire [14:0] to_mem_wdata__val;
	reg [7:0] recv_const_rdy_vec;
	reg [7:0] recv_from_ctrl_rdy_vec;
	reg [7:0] recv_in_rdy_vec [0:3];
	reg [7:0] recv_opt_rdy_vec;
	wire [0:0] basicfu_a__clear;
	wire [0:0] basicfu_a__clk;
	wire [3:0] basicfu_a__ctrl_addr_inport;
	wire [0:0] basicfu_a__reset;
	wire [18:0] basicfu_a__from_mem_rdata__msg;
	wire [0:0] basicfu_a__from_mem_rdata__rdy;
	wire [0:0] basicfu_a__from_mem_rdata__val;
	reg [18:0] basicfu_a__recv_const__msg;
	wire [0:0] basicfu_a__recv_const__rdy;
	reg [0:0] basicfu_a__recv_const__val;
	reg [179:0] basicfu_a__recv_from_ctrl_mem__msg;
	wire [0:0] basicfu_a__recv_from_ctrl_mem__rdy;
	reg [0:0] basicfu_a__recv_from_ctrl_mem__val;
	reg [75:0] basicfu_a__recv_in__msg;
	wire [3:0] basicfu_a__recv_in__rdy;
	reg [3:0] basicfu_a__recv_in__val;
	reg [142:0] basicfu_a__recv_opt__msg;
	wire [0:0] basicfu_a__recv_opt__rdy;
	reg [0:0] basicfu_a__recv_opt__val;
	wire [37:0] basicfu_a__send_out__msg;
	reg [1:0] basicfu_a__send_out__rdy;
	wire [1:0] basicfu_a__send_out__val;
	wire [179:0] basicfu_a__send_to_ctrl_mem__msg;
	reg [0:0] basicfu_a__send_to_ctrl_mem__rdy;
	wire [0:0] basicfu_a__send_to_ctrl_mem__val;
	wire [7:0] basicfu_a__to_mem_raddr__msg;
	wire [0:0] basicfu_a__to_mem_raddr__rdy;
	wire [0:0] basicfu_a__to_mem_raddr__val;
	wire [7:0] basicfu_a__to_mem_waddr__msg;
	wire [0:0] basicfu_a__to_mem_waddr__rdy;
	wire [0:0] basicfu_a__to_mem_waddr__val;
	wire [18:0] basicfu_a__to_mem_wdata__msg;
	wire [0:0] basicfu_a__to_mem_wdata__rdy;
	wire [0:0] basicfu_a__to_mem_wdata__val;
	MulRTL__60c2e142eb4f83a5 basicfu_a(
		.clear(basicfu_a__clear),
		.clk(basicfu_a__clk),
		.ctrl_addr_inport(basicfu_a__ctrl_addr_inport),
		.reset(basicfu_a__reset),
		.from_mem_rdata__msg(basicfu_a__from_mem_rdata__msg),
		.from_mem_rdata__rdy(basicfu_a__from_mem_rdata__rdy),
		.from_mem_rdata__val(basicfu_a__from_mem_rdata__val),
		.recv_const__msg(basicfu_a__recv_const__msg),
		.recv_const__rdy(basicfu_a__recv_const__rdy),
		.recv_const__val(basicfu_a__recv_const__val),
		.recv_from_ctrl_mem__msg(basicfu_a__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(basicfu_a__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(basicfu_a__recv_from_ctrl_mem__val),
		.recv_in__msg(basicfu_a__recv_in__msg),
		.recv_in__rdy(basicfu_a__recv_in__rdy),
		.recv_in__val(basicfu_a__recv_in__val),
		.recv_opt__msg(basicfu_a__recv_opt__msg),
		.recv_opt__rdy(basicfu_a__recv_opt__rdy),
		.recv_opt__val(basicfu_a__recv_opt__val),
		.send_out__msg(basicfu_a__send_out__msg),
		.send_out__rdy(basicfu_a__send_out__rdy),
		.send_out__val(basicfu_a__send_out__val),
		.send_to_ctrl_mem__msg(basicfu_a__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(basicfu_a__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(basicfu_a__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(basicfu_a__to_mem_raddr__msg),
		.to_mem_raddr__rdy(basicfu_a__to_mem_raddr__rdy),
		.to_mem_raddr__val(basicfu_a__to_mem_raddr__val),
		.to_mem_waddr__msg(basicfu_a__to_mem_waddr__msg),
		.to_mem_waddr__rdy(basicfu_a__to_mem_waddr__rdy),
		.to_mem_waddr__val(basicfu_a__to_mem_waddr__val),
		.to_mem_wdata__msg(basicfu_a__to_mem_wdata__msg),
		.to_mem_wdata__rdy(basicfu_a__to_mem_wdata__rdy),
		.to_mem_wdata__val(basicfu_a__to_mem_wdata__val)
	);
	wire [0:0] basicfu_b__clear;
	wire [0:0] basicfu_b__clk;
	wire [3:0] basicfu_b__ctrl_addr_inport;
	wire [0:0] basicfu_b__reset;
	wire [18:0] basicfu_b__from_mem_rdata__msg;
	wire [0:0] basicfu_b__from_mem_rdata__rdy;
	wire [0:0] basicfu_b__from_mem_rdata__val;
	reg [18:0] basicfu_b__recv_const__msg;
	wire [0:0] basicfu_b__recv_const__rdy;
	reg [0:0] basicfu_b__recv_const__val;
	reg [179:0] basicfu_b__recv_from_ctrl_mem__msg;
	wire [0:0] basicfu_b__recv_from_ctrl_mem__rdy;
	reg [0:0] basicfu_b__recv_from_ctrl_mem__val;
	reg [75:0] basicfu_b__recv_in__msg;
	wire [3:0] basicfu_b__recv_in__rdy;
	reg [3:0] basicfu_b__recv_in__val;
	reg [142:0] basicfu_b__recv_opt__msg;
	wire [0:0] basicfu_b__recv_opt__rdy;
	reg [0:0] basicfu_b__recv_opt__val;
	wire [37:0] basicfu_b__send_out__msg;
	reg [1:0] basicfu_b__send_out__rdy;
	wire [1:0] basicfu_b__send_out__val;
	wire [179:0] basicfu_b__send_to_ctrl_mem__msg;
	reg [0:0] basicfu_b__send_to_ctrl_mem__rdy;
	wire [0:0] basicfu_b__send_to_ctrl_mem__val;
	wire [7:0] basicfu_b__to_mem_raddr__msg;
	wire [0:0] basicfu_b__to_mem_raddr__rdy;
	wire [0:0] basicfu_b__to_mem_raddr__val;
	wire [7:0] basicfu_b__to_mem_waddr__msg;
	wire [0:0] basicfu_b__to_mem_waddr__rdy;
	wire [0:0] basicfu_b__to_mem_waddr__val;
	wire [18:0] basicfu_b__to_mem_wdata__msg;
	wire [0:0] basicfu_b__to_mem_wdata__rdy;
	wire [0:0] basicfu_b__to_mem_wdata__val;
	ShifterRTL__60c2e142eb4f83a5 basicfu_b(
		.clear(basicfu_b__clear),
		.clk(basicfu_b__clk),
		.ctrl_addr_inport(basicfu_b__ctrl_addr_inport),
		.reset(basicfu_b__reset),
		.from_mem_rdata__msg(basicfu_b__from_mem_rdata__msg),
		.from_mem_rdata__rdy(basicfu_b__from_mem_rdata__rdy),
		.from_mem_rdata__val(basicfu_b__from_mem_rdata__val),
		.recv_const__msg(basicfu_b__recv_const__msg),
		.recv_const__rdy(basicfu_b__recv_const__rdy),
		.recv_const__val(basicfu_b__recv_const__val),
		.recv_from_ctrl_mem__msg(basicfu_b__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(basicfu_b__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(basicfu_b__recv_from_ctrl_mem__val),
		.recv_in__msg(basicfu_b__recv_in__msg),
		.recv_in__rdy(basicfu_b__recv_in__rdy),
		.recv_in__val(basicfu_b__recv_in__val),
		.recv_opt__msg(basicfu_b__recv_opt__msg),
		.recv_opt__rdy(basicfu_b__recv_opt__rdy),
		.recv_opt__val(basicfu_b__recv_opt__val),
		.send_out__msg(basicfu_b__send_out__msg),
		.send_out__rdy(basicfu_b__send_out__rdy),
		.send_out__val(basicfu_b__send_out__val),
		.send_to_ctrl_mem__msg(basicfu_b__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(basicfu_b__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(basicfu_b__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(basicfu_b__to_mem_raddr__msg),
		.to_mem_raddr__rdy(basicfu_b__to_mem_raddr__rdy),
		.to_mem_raddr__val(basicfu_b__to_mem_raddr__val),
		.to_mem_waddr__msg(basicfu_b__to_mem_waddr__msg),
		.to_mem_waddr__rdy(basicfu_b__to_mem_waddr__rdy),
		.to_mem_waddr__val(basicfu_b__to_mem_waddr__val),
		.to_mem_wdata__msg(basicfu_b__to_mem_wdata__msg),
		.to_mem_wdata__rdy(basicfu_b__to_mem_wdata__rdy),
		.to_mem_wdata__val(basicfu_b__to_mem_wdata__val)
	);
	wire [0:0] basicfu_c__clear;
	wire [0:0] basicfu_c__clk;
	wire [3:0] basicfu_c__ctrl_addr_inport;
	wire [0:0] basicfu_c__reset;
	wire [18:0] basicfu_c__from_mem_rdata__msg;
	wire [0:0] basicfu_c__from_mem_rdata__rdy;
	wire [0:0] basicfu_c__from_mem_rdata__val;
	reg [18:0] basicfu_c__recv_const__msg;
	wire [0:0] basicfu_c__recv_const__rdy;
	reg [0:0] basicfu_c__recv_const__val;
	reg [179:0] basicfu_c__recv_from_ctrl_mem__msg;
	wire [0:0] basicfu_c__recv_from_ctrl_mem__rdy;
	reg [0:0] basicfu_c__recv_from_ctrl_mem__val;
	reg [75:0] basicfu_c__recv_in__msg;
	wire [3:0] basicfu_c__recv_in__rdy;
	reg [3:0] basicfu_c__recv_in__val;
	reg [142:0] basicfu_c__recv_opt__msg;
	wire [0:0] basicfu_c__recv_opt__rdy;
	reg [0:0] basicfu_c__recv_opt__val;
	wire [37:0] basicfu_c__send_out__msg;
	reg [1:0] basicfu_c__send_out__rdy;
	wire [1:0] basicfu_c__send_out__val;
	wire [179:0] basicfu_c__send_to_ctrl_mem__msg;
	reg [0:0] basicfu_c__send_to_ctrl_mem__rdy;
	wire [0:0] basicfu_c__send_to_ctrl_mem__val;
	wire [7:0] basicfu_c__to_mem_raddr__msg;
	wire [0:0] basicfu_c__to_mem_raddr__rdy;
	wire [0:0] basicfu_c__to_mem_raddr__val;
	wire [7:0] basicfu_c__to_mem_waddr__msg;
	wire [0:0] basicfu_c__to_mem_waddr__rdy;
	wire [0:0] basicfu_c__to_mem_waddr__val;
	wire [18:0] basicfu_c__to_mem_wdata__msg;
	wire [0:0] basicfu_c__to_mem_wdata__rdy;
	wire [0:0] basicfu_c__to_mem_wdata__val;
	LogicRTL__60c2e142eb4f83a5 basicfu_c(
		.clear(basicfu_c__clear),
		.clk(basicfu_c__clk),
		.ctrl_addr_inport(basicfu_c__ctrl_addr_inport),
		.reset(basicfu_c__reset),
		.from_mem_rdata__msg(basicfu_c__from_mem_rdata__msg),
		.from_mem_rdata__rdy(basicfu_c__from_mem_rdata__rdy),
		.from_mem_rdata__val(basicfu_c__from_mem_rdata__val),
		.recv_const__msg(basicfu_c__recv_const__msg),
		.recv_const__rdy(basicfu_c__recv_const__rdy),
		.recv_const__val(basicfu_c__recv_const__val),
		.recv_from_ctrl_mem__msg(basicfu_c__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(basicfu_c__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(basicfu_c__recv_from_ctrl_mem__val),
		.recv_in__msg(basicfu_c__recv_in__msg),
		.recv_in__rdy(basicfu_c__recv_in__rdy),
		.recv_in__val(basicfu_c__recv_in__val),
		.recv_opt__msg(basicfu_c__recv_opt__msg),
		.recv_opt__rdy(basicfu_c__recv_opt__rdy),
		.recv_opt__val(basicfu_c__recv_opt__val),
		.send_out__msg(basicfu_c__send_out__msg),
		.send_out__rdy(basicfu_c__send_out__rdy),
		.send_out__val(basicfu_c__send_out__val),
		.send_to_ctrl_mem__msg(basicfu_c__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(basicfu_c__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(basicfu_c__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(basicfu_c__to_mem_raddr__msg),
		.to_mem_raddr__rdy(basicfu_c__to_mem_raddr__rdy),
		.to_mem_raddr__val(basicfu_c__to_mem_raddr__val),
		.to_mem_waddr__msg(basicfu_c__to_mem_waddr__msg),
		.to_mem_waddr__rdy(basicfu_c__to_mem_waddr__rdy),
		.to_mem_waddr__val(basicfu_c__to_mem_waddr__val),
		.to_mem_wdata__msg(basicfu_c__to_mem_wdata__msg),
		.to_mem_wdata__rdy(basicfu_c__to_mem_wdata__rdy),
		.to_mem_wdata__val(basicfu_c__to_mem_wdata__val)
	);
	wire [0:0] basicfu_d__clear;
	wire [0:0] basicfu_d__clk;
	wire [3:0] basicfu_d__ctrl_addr_inport;
	wire [0:0] basicfu_d__reset;
	wire [18:0] basicfu_d__from_mem_rdata__msg;
	wire [0:0] basicfu_d__from_mem_rdata__rdy;
	wire [0:0] basicfu_d__from_mem_rdata__val;
	reg [18:0] basicfu_d__recv_const__msg;
	wire [0:0] basicfu_d__recv_const__rdy;
	reg [0:0] basicfu_d__recv_const__val;
	reg [179:0] basicfu_d__recv_from_ctrl_mem__msg;
	wire [0:0] basicfu_d__recv_from_ctrl_mem__rdy;
	reg [0:0] basicfu_d__recv_from_ctrl_mem__val;
	reg [75:0] basicfu_d__recv_in__msg;
	wire [3:0] basicfu_d__recv_in__rdy;
	reg [3:0] basicfu_d__recv_in__val;
	reg [142:0] basicfu_d__recv_opt__msg;
	wire [0:0] basicfu_d__recv_opt__rdy;
	reg [0:0] basicfu_d__recv_opt__val;
	wire [37:0] basicfu_d__send_out__msg;
	reg [1:0] basicfu_d__send_out__rdy;
	wire [1:0] basicfu_d__send_out__val;
	wire [179:0] basicfu_d__send_to_ctrl_mem__msg;
	reg [0:0] basicfu_d__send_to_ctrl_mem__rdy;
	wire [0:0] basicfu_d__send_to_ctrl_mem__val;
	wire [7:0] basicfu_d__to_mem_raddr__msg;
	wire [0:0] basicfu_d__to_mem_raddr__rdy;
	wire [0:0] basicfu_d__to_mem_raddr__val;
	wire [7:0] basicfu_d__to_mem_waddr__msg;
	wire [0:0] basicfu_d__to_mem_waddr__rdy;
	wire [0:0] basicfu_d__to_mem_waddr__val;
	wire [18:0] basicfu_d__to_mem_wdata__msg;
	wire [0:0] basicfu_d__to_mem_wdata__rdy;
	wire [0:0] basicfu_d__to_mem_wdata__val;
	SelRTL__60c2e142eb4f83a5 basicfu_d(
		.clear(basicfu_d__clear),
		.clk(basicfu_d__clk),
		.ctrl_addr_inport(basicfu_d__ctrl_addr_inport),
		.reset(basicfu_d__reset),
		.from_mem_rdata__msg(basicfu_d__from_mem_rdata__msg),
		.from_mem_rdata__rdy(basicfu_d__from_mem_rdata__rdy),
		.from_mem_rdata__val(basicfu_d__from_mem_rdata__val),
		.recv_const__msg(basicfu_d__recv_const__msg),
		.recv_const__rdy(basicfu_d__recv_const__rdy),
		.recv_const__val(basicfu_d__recv_const__val),
		.recv_from_ctrl_mem__msg(basicfu_d__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(basicfu_d__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(basicfu_d__recv_from_ctrl_mem__val),
		.recv_in__msg(basicfu_d__recv_in__msg),
		.recv_in__rdy(basicfu_d__recv_in__rdy),
		.recv_in__val(basicfu_d__recv_in__val),
		.recv_opt__msg(basicfu_d__recv_opt__msg),
		.recv_opt__rdy(basicfu_d__recv_opt__rdy),
		.recv_opt__val(basicfu_d__recv_opt__val),
		.send_out__msg(basicfu_d__send_out__msg),
		.send_out__rdy(basicfu_d__send_out__rdy),
		.send_out__val(basicfu_d__send_out__val),
		.send_to_ctrl_mem__msg(basicfu_d__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(basicfu_d__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(basicfu_d__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(basicfu_d__to_mem_raddr__msg),
		.to_mem_raddr__rdy(basicfu_d__to_mem_raddr__rdy),
		.to_mem_raddr__val(basicfu_d__to_mem_raddr__val),
		.to_mem_waddr__msg(basicfu_d__to_mem_waddr__msg),
		.to_mem_waddr__rdy(basicfu_d__to_mem_waddr__rdy),
		.to_mem_waddr__val(basicfu_d__to_mem_waddr__val),
		.to_mem_wdata__msg(basicfu_d__to_mem_wdata__msg),
		.to_mem_wdata__rdy(basicfu_d__to_mem_wdata__rdy),
		.to_mem_wdata__val(basicfu_d__to_mem_wdata__val)
	);
	wire [0:0] basicfu_e__clear;
	wire [0:0] basicfu_e__clk;
	wire [3:0] basicfu_e__ctrl_addr_inport;
	wire [0:0] basicfu_e__reset;
	wire [18:0] basicfu_e__from_mem_rdata__msg;
	wire [0:0] basicfu_e__from_mem_rdata__rdy;
	wire [0:0] basicfu_e__from_mem_rdata__val;
	reg [18:0] basicfu_e__recv_const__msg;
	wire [0:0] basicfu_e__recv_const__rdy;
	reg [0:0] basicfu_e__recv_const__val;
	reg [179:0] basicfu_e__recv_from_ctrl_mem__msg;
	wire [0:0] basicfu_e__recv_from_ctrl_mem__rdy;
	reg [0:0] basicfu_e__recv_from_ctrl_mem__val;
	reg [75:0] basicfu_e__recv_in__msg;
	wire [3:0] basicfu_e__recv_in__rdy;
	reg [3:0] basicfu_e__recv_in__val;
	reg [142:0] basicfu_e__recv_opt__msg;
	wire [0:0] basicfu_e__recv_opt__rdy;
	reg [0:0] basicfu_e__recv_opt__val;
	wire [37:0] basicfu_e__send_out__msg;
	reg [1:0] basicfu_e__send_out__rdy;
	wire [1:0] basicfu_e__send_out__val;
	wire [179:0] basicfu_e__send_to_ctrl_mem__msg;
	reg [0:0] basicfu_e__send_to_ctrl_mem__rdy;
	wire [0:0] basicfu_e__send_to_ctrl_mem__val;
	wire [7:0] basicfu_e__to_mem_raddr__msg;
	wire [0:0] basicfu_e__to_mem_raddr__rdy;
	wire [0:0] basicfu_e__to_mem_raddr__val;
	wire [7:0] basicfu_e__to_mem_waddr__msg;
	wire [0:0] basicfu_e__to_mem_waddr__rdy;
	wire [0:0] basicfu_e__to_mem_waddr__val;
	wire [18:0] basicfu_e__to_mem_wdata__msg;
	wire [0:0] basicfu_e__to_mem_wdata__rdy;
	wire [0:0] basicfu_e__to_mem_wdata__val;
	RetRTL__60c2e142eb4f83a5 basicfu_e(
		.clear(basicfu_e__clear),
		.clk(basicfu_e__clk),
		.ctrl_addr_inport(basicfu_e__ctrl_addr_inport),
		.reset(basicfu_e__reset),
		.from_mem_rdata__msg(basicfu_e__from_mem_rdata__msg),
		.from_mem_rdata__rdy(basicfu_e__from_mem_rdata__rdy),
		.from_mem_rdata__val(basicfu_e__from_mem_rdata__val),
		.recv_const__msg(basicfu_e__recv_const__msg),
		.recv_const__rdy(basicfu_e__recv_const__rdy),
		.recv_const__val(basicfu_e__recv_const__val),
		.recv_from_ctrl_mem__msg(basicfu_e__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(basicfu_e__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(basicfu_e__recv_from_ctrl_mem__val),
		.recv_in__msg(basicfu_e__recv_in__msg),
		.recv_in__rdy(basicfu_e__recv_in__rdy),
		.recv_in__val(basicfu_e__recv_in__val),
		.recv_opt__msg(basicfu_e__recv_opt__msg),
		.recv_opt__rdy(basicfu_e__recv_opt__rdy),
		.recv_opt__val(basicfu_e__recv_opt__val),
		.send_out__msg(basicfu_e__send_out__msg),
		.send_out__rdy(basicfu_e__send_out__rdy),
		.send_out__val(basicfu_e__send_out__val),
		.send_to_ctrl_mem__msg(basicfu_e__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(basicfu_e__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(basicfu_e__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(basicfu_e__to_mem_raddr__msg),
		.to_mem_raddr__rdy(basicfu_e__to_mem_raddr__rdy),
		.to_mem_raddr__val(basicfu_e__to_mem_raddr__val),
		.to_mem_waddr__msg(basicfu_e__to_mem_waddr__msg),
		.to_mem_waddr__rdy(basicfu_e__to_mem_waddr__rdy),
		.to_mem_waddr__val(basicfu_e__to_mem_waddr__val),
		.to_mem_wdata__msg(basicfu_e__to_mem_wdata__msg),
		.to_mem_wdata__rdy(basicfu_e__to_mem_wdata__rdy),
		.to_mem_wdata__val(basicfu_e__to_mem_wdata__val)
	);
	wire [3:0] template_a__clear;
	wire [0:0] template_a__clk;
	wire [3:0] template_a__ctrl_addr_inport;
	wire [0:0] template_a__is_composite_out;
	wire [2:0] template_a__prologue_count_inport;
	wire [0:0] template_a__reset;
	wire [4:0] template_a__tile_id;
	wire [75:0] template_a__from_mem_rdata__msg;
	wire [3:0] template_a__from_mem_rdata__rdy;
	wire [3:0] template_a__from_mem_rdata__val;
	reg [18:0] template_a__recv_const__msg;
	wire [0:0] template_a__recv_const__rdy;
	reg [0:0] template_a__recv_const__val;
	reg [179:0] template_a__recv_from_ctrl_mem__msg;
	wire [0:0] template_a__recv_from_ctrl_mem__rdy;
	reg [0:0] template_a__recv_from_ctrl_mem__val;
	reg [75:0] template_a__recv_in__msg;
	wire [3:0] template_a__recv_in__rdy;
	reg [3:0] template_a__recv_in__val;
	reg [142:0] template_a__recv_opt__msg;
	wire [0:0] template_a__recv_opt__rdy;
	reg [0:0] template_a__recv_opt__val;
	wire [204:0] template_a__recv_pkt_from_controller__msg;
	wire [0:0] template_a__recv_pkt_from_controller__rdy;
	wire [0:0] template_a__recv_pkt_from_controller__val;
	wire [37:0] template_a__send_out__msg;
	reg [1:0] template_a__send_out__rdy;
	wire [1:0] template_a__send_out__val;
	wire [179:0] template_a__send_to_ctrl_mem__msg;
	reg [0:0] template_a__send_to_ctrl_mem__rdy;
	wire [0:0] template_a__send_to_ctrl_mem__val;
	wire [31:0] template_a__to_mem_raddr__msg;
	wire [3:0] template_a__to_mem_raddr__rdy;
	wire [3:0] template_a__to_mem_raddr__val;
	wire [31:0] template_a__to_mem_waddr__msg;
	wire [3:0] template_a__to_mem_waddr__rdy;
	wire [3:0] template_a__to_mem_waddr__val;
	wire [75:0] template_a__to_mem_wdata__msg;
	wire [3:0] template_a__to_mem_wdata__rdy;
	wire [3:0] template_a__to_mem_wdata__val;
	TemplateRTL__86a84936c5d8479c template_a(
		.clear(template_a__clear),
		.clk(template_a__clk),
		.ctrl_addr_inport(template_a__ctrl_addr_inport),
		.is_composite_out(template_a__is_composite_out),
		.prologue_count_inport(template_a__prologue_count_inport),
		.reset(template_a__reset),
		.tile_id(template_a__tile_id),
		.from_mem_rdata__msg(template_a__from_mem_rdata__msg),
		.from_mem_rdata__rdy(template_a__from_mem_rdata__rdy),
		.from_mem_rdata__val(template_a__from_mem_rdata__val),
		.recv_const__msg(template_a__recv_const__msg),
		.recv_const__rdy(template_a__recv_const__rdy),
		.recv_const__val(template_a__recv_const__val),
		.recv_from_ctrl_mem__msg(template_a__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(template_a__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(template_a__recv_from_ctrl_mem__val),
		.recv_in__msg(template_a__recv_in__msg),
		.recv_in__rdy(template_a__recv_in__rdy),
		.recv_in__val(template_a__recv_in__val),
		.recv_opt__msg(template_a__recv_opt__msg),
		.recv_opt__rdy(template_a__recv_opt__rdy),
		.recv_opt__val(template_a__recv_opt__val),
		.recv_pkt_from_controller__msg(template_a__recv_pkt_from_controller__msg),
		.recv_pkt_from_controller__rdy(template_a__recv_pkt_from_controller__rdy),
		.recv_pkt_from_controller__val(template_a__recv_pkt_from_controller__val),
		.send_out__msg(template_a__send_out__msg),
		.send_out__rdy(template_a__send_out__rdy),
		.send_out__val(template_a__send_out__val),
		.send_to_ctrl_mem__msg(template_a__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(template_a__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(template_a__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(template_a__to_mem_raddr__msg),
		.to_mem_raddr__rdy(template_a__to_mem_raddr__rdy),
		.to_mem_raddr__val(template_a__to_mem_raddr__val),
		.to_mem_waddr__msg(template_a__to_mem_waddr__msg),
		.to_mem_waddr__rdy(template_a__to_mem_waddr__rdy),
		.to_mem_waddr__val(template_a__to_mem_waddr__val),
		.to_mem_wdata__msg(template_a__to_mem_wdata__msg),
		.to_mem_wdata__rdy(template_a__to_mem_wdata__rdy),
		.to_mem_wdata__val(template_a__to_mem_wdata__val)
	);
	wire [2:0] template_b__clear;
	wire [0:0] template_b__clk;
	wire [3:0] template_b__ctrl_addr_inport;
	wire [0:0] template_b__is_composite_out;
	wire [2:0] template_b__prologue_count_inport;
	wire [0:0] template_b__reset;
	wire [4:0] template_b__tile_id;
	wire [56:0] template_b__from_mem_rdata__msg;
	wire [2:0] template_b__from_mem_rdata__rdy;
	wire [2:0] template_b__from_mem_rdata__val;
	reg [18:0] template_b__recv_const__msg;
	wire [0:0] template_b__recv_const__rdy;
	reg [0:0] template_b__recv_const__val;
	reg [179:0] template_b__recv_from_ctrl_mem__msg;
	wire [0:0] template_b__recv_from_ctrl_mem__rdy;
	reg [0:0] template_b__recv_from_ctrl_mem__val;
	reg [75:0] template_b__recv_in__msg;
	wire [3:0] template_b__recv_in__rdy;
	reg [3:0] template_b__recv_in__val;
	reg [142:0] template_b__recv_opt__msg;
	wire [0:0] template_b__recv_opt__rdy;
	reg [0:0] template_b__recv_opt__val;
	wire [204:0] template_b__recv_pkt_from_controller__msg;
	wire [0:0] template_b__recv_pkt_from_controller__rdy;
	wire [0:0] template_b__recv_pkt_from_controller__val;
	wire [37:0] template_b__send_out__msg;
	reg [1:0] template_b__send_out__rdy;
	wire [1:0] template_b__send_out__val;
	wire [179:0] template_b__send_to_ctrl_mem__msg;
	reg [0:0] template_b__send_to_ctrl_mem__rdy;
	wire [0:0] template_b__send_to_ctrl_mem__val;
	wire [23:0] template_b__to_mem_raddr__msg;
	wire [2:0] template_b__to_mem_raddr__rdy;
	wire [2:0] template_b__to_mem_raddr__val;
	wire [23:0] template_b__to_mem_waddr__msg;
	wire [2:0] template_b__to_mem_waddr__rdy;
	wire [2:0] template_b__to_mem_waddr__val;
	wire [56:0] template_b__to_mem_wdata__msg;
	wire [2:0] template_b__to_mem_wdata__rdy;
	wire [2:0] template_b__to_mem_wdata__val;
	TemplateRTL__4e9cc4545b7dc699 template_b(
		.clear(template_b__clear),
		.clk(template_b__clk),
		.ctrl_addr_inport(template_b__ctrl_addr_inport),
		.is_composite_out(template_b__is_composite_out),
		.prologue_count_inport(template_b__prologue_count_inport),
		.reset(template_b__reset),
		.tile_id(template_b__tile_id),
		.from_mem_rdata__msg(template_b__from_mem_rdata__msg),
		.from_mem_rdata__rdy(template_b__from_mem_rdata__rdy),
		.from_mem_rdata__val(template_b__from_mem_rdata__val),
		.recv_const__msg(template_b__recv_const__msg),
		.recv_const__rdy(template_b__recv_const__rdy),
		.recv_const__val(template_b__recv_const__val),
		.recv_from_ctrl_mem__msg(template_b__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(template_b__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(template_b__recv_from_ctrl_mem__val),
		.recv_in__msg(template_b__recv_in__msg),
		.recv_in__rdy(template_b__recv_in__rdy),
		.recv_in__val(template_b__recv_in__val),
		.recv_opt__msg(template_b__recv_opt__msg),
		.recv_opt__rdy(template_b__recv_opt__rdy),
		.recv_opt__val(template_b__recv_opt__val),
		.recv_pkt_from_controller__msg(template_b__recv_pkt_from_controller__msg),
		.recv_pkt_from_controller__rdy(template_b__recv_pkt_from_controller__rdy),
		.recv_pkt_from_controller__val(template_b__recv_pkt_from_controller__val),
		.send_out__msg(template_b__send_out__msg),
		.send_out__rdy(template_b__send_out__rdy),
		.send_out__val(template_b__send_out__val),
		.send_to_ctrl_mem__msg(template_b__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(template_b__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(template_b__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(template_b__to_mem_raddr__msg),
		.to_mem_raddr__rdy(template_b__to_mem_raddr__rdy),
		.to_mem_raddr__val(template_b__to_mem_raddr__val),
		.to_mem_waddr__msg(template_b__to_mem_waddr__msg),
		.to_mem_waddr__rdy(template_b__to_mem_waddr__rdy),
		.to_mem_waddr__val(template_b__to_mem_waddr__val),
		.to_mem_wdata__msg(template_b__to_mem_wdata__msg),
		.to_mem_wdata__rdy(template_b__to_mem_wdata__rdy),
		.to_mem_wdata__val(template_b__to_mem_wdata__val)
	);
	wire [2:0] template_c__clear;
	wire [0:0] template_c__clk;
	wire [3:0] template_c__ctrl_addr_inport;
	wire [0:0] template_c__is_composite_out;
	wire [2:0] template_c__prologue_count_inport;
	wire [0:0] template_c__reset;
	wire [4:0] template_c__tile_id;
	wire [56:0] template_c__from_mem_rdata__msg;
	wire [2:0] template_c__from_mem_rdata__rdy;
	wire [2:0] template_c__from_mem_rdata__val;
	reg [18:0] template_c__recv_const__msg;
	wire [0:0] template_c__recv_const__rdy;
	reg [0:0] template_c__recv_const__val;
	reg [179:0] template_c__recv_from_ctrl_mem__msg;
	wire [0:0] template_c__recv_from_ctrl_mem__rdy;
	reg [0:0] template_c__recv_from_ctrl_mem__val;
	reg [75:0] template_c__recv_in__msg;
	wire [3:0] template_c__recv_in__rdy;
	reg [3:0] template_c__recv_in__val;
	reg [142:0] template_c__recv_opt__msg;
	wire [0:0] template_c__recv_opt__rdy;
	reg [0:0] template_c__recv_opt__val;
	wire [204:0] template_c__recv_pkt_from_controller__msg;
	wire [0:0] template_c__recv_pkt_from_controller__rdy;
	wire [0:0] template_c__recv_pkt_from_controller__val;
	wire [37:0] template_c__send_out__msg;
	reg [1:0] template_c__send_out__rdy;
	wire [1:0] template_c__send_out__val;
	wire [179:0] template_c__send_to_ctrl_mem__msg;
	reg [0:0] template_c__send_to_ctrl_mem__rdy;
	wire [0:0] template_c__send_to_ctrl_mem__val;
	wire [23:0] template_c__to_mem_raddr__msg;
	wire [2:0] template_c__to_mem_raddr__rdy;
	wire [2:0] template_c__to_mem_raddr__val;
	wire [23:0] template_c__to_mem_waddr__msg;
	wire [2:0] template_c__to_mem_waddr__rdy;
	wire [2:0] template_c__to_mem_waddr__val;
	wire [56:0] template_c__to_mem_wdata__msg;
	wire [2:0] template_c__to_mem_wdata__rdy;
	wire [2:0] template_c__to_mem_wdata__val;
	TemplateRTL__76255f6ba1796d6a template_c(
		.clear(template_c__clear),
		.clk(template_c__clk),
		.ctrl_addr_inport(template_c__ctrl_addr_inport),
		.is_composite_out(template_c__is_composite_out),
		.prologue_count_inport(template_c__prologue_count_inport),
		.reset(template_c__reset),
		.tile_id(template_c__tile_id),
		.from_mem_rdata__msg(template_c__from_mem_rdata__msg),
		.from_mem_rdata__rdy(template_c__from_mem_rdata__rdy),
		.from_mem_rdata__val(template_c__from_mem_rdata__val),
		.recv_const__msg(template_c__recv_const__msg),
		.recv_const__rdy(template_c__recv_const__rdy),
		.recv_const__val(template_c__recv_const__val),
		.recv_from_ctrl_mem__msg(template_c__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(template_c__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(template_c__recv_from_ctrl_mem__val),
		.recv_in__msg(template_c__recv_in__msg),
		.recv_in__rdy(template_c__recv_in__rdy),
		.recv_in__val(template_c__recv_in__val),
		.recv_opt__msg(template_c__recv_opt__msg),
		.recv_opt__rdy(template_c__recv_opt__rdy),
		.recv_opt__val(template_c__recv_opt__val),
		.recv_pkt_from_controller__msg(template_c__recv_pkt_from_controller__msg),
		.recv_pkt_from_controller__rdy(template_c__recv_pkt_from_controller__rdy),
		.recv_pkt_from_controller__val(template_c__recv_pkt_from_controller__val),
		.send_out__msg(template_c__send_out__msg),
		.send_out__rdy(template_c__send_out__rdy),
		.send_out__val(template_c__send_out__val),
		.send_to_ctrl_mem__msg(template_c__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(template_c__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(template_c__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(template_c__to_mem_raddr__msg),
		.to_mem_raddr__rdy(template_c__to_mem_raddr__rdy),
		.to_mem_raddr__val(template_c__to_mem_raddr__val),
		.to_mem_waddr__msg(template_c__to_mem_waddr__msg),
		.to_mem_waddr__rdy(template_c__to_mem_waddr__rdy),
		.to_mem_waddr__val(template_c__to_mem_waddr__val),
		.to_mem_wdata__msg(template_c__to_mem_wdata__msg),
		.to_mem_wdata__rdy(template_c__to_mem_wdata__rdy),
		.to_mem_wdata__val(template_c__to_mem_wdata__val)
	);
	reg [0:0] __tmpvar__route_and_aggregate_any_composite;
	always @(*) begin : connect_to_controller
		if (_sv2v_0)
			;
		template_a__recv_from_ctrl_mem__msg = recv_from_ctrl_mem__msg;
		template_a__recv_from_ctrl_mem__val = recv_from_ctrl_mem__val;
		recv_from_ctrl_rdy_vec[3'd0] = template_a__recv_from_ctrl_mem__rdy;
		template_b__recv_from_ctrl_mem__msg = recv_from_ctrl_mem__msg;
		template_b__recv_from_ctrl_mem__val = recv_from_ctrl_mem__val;
		recv_from_ctrl_rdy_vec[3'd1] = template_b__recv_from_ctrl_mem__rdy;
		template_c__recv_from_ctrl_mem__msg = recv_from_ctrl_mem__msg;
		template_c__recv_from_ctrl_mem__val = recv_from_ctrl_mem__val;
		recv_from_ctrl_rdy_vec[3'd2] = template_c__recv_from_ctrl_mem__rdy;
		basicfu_a__recv_from_ctrl_mem__msg = recv_from_ctrl_mem__msg;
		basicfu_a__recv_from_ctrl_mem__val = recv_from_ctrl_mem__val;
		recv_from_ctrl_rdy_vec[3'd3] = basicfu_a__recv_from_ctrl_mem__rdy;
		basicfu_b__recv_from_ctrl_mem__msg = recv_from_ctrl_mem__msg;
		basicfu_b__recv_from_ctrl_mem__val = recv_from_ctrl_mem__val;
		recv_from_ctrl_rdy_vec[3'd4] = basicfu_b__recv_from_ctrl_mem__rdy;
		basicfu_c__recv_from_ctrl_mem__msg = recv_from_ctrl_mem__msg;
		basicfu_c__recv_from_ctrl_mem__val = recv_from_ctrl_mem__val;
		recv_from_ctrl_rdy_vec[3'd5] = basicfu_c__recv_from_ctrl_mem__rdy;
		basicfu_d__recv_from_ctrl_mem__msg = recv_from_ctrl_mem__msg;
		basicfu_d__recv_from_ctrl_mem__val = recv_from_ctrl_mem__val;
		recv_from_ctrl_rdy_vec[3'd6] = basicfu_d__recv_from_ctrl_mem__rdy;
		basicfu_e__recv_from_ctrl_mem__msg = recv_from_ctrl_mem__msg;
		basicfu_e__recv_from_ctrl_mem__val = recv_from_ctrl_mem__val;
		recv_from_ctrl_rdy_vec[3'd7] = basicfu_e__recv_from_ctrl_mem__rdy;
		recv_from_ctrl_mem__rdy = |recv_from_ctrl_rdy_vec;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		send_to_ctrl_mem__val = 1'd0;
		if (template_a__send_to_ctrl_mem__val) begin
			send_to_ctrl_mem__msg = template_a__send_to_ctrl_mem__msg;
			send_to_ctrl_mem__val = template_a__send_to_ctrl_mem__val;
		end
		template_a__send_to_ctrl_mem__rdy = send_to_ctrl_mem__rdy;
		if (template_b__send_to_ctrl_mem__val) begin
			send_to_ctrl_mem__msg = template_b__send_to_ctrl_mem__msg;
			send_to_ctrl_mem__val = template_b__send_to_ctrl_mem__val;
		end
		template_b__send_to_ctrl_mem__rdy = send_to_ctrl_mem__rdy;
		if (template_c__send_to_ctrl_mem__val) begin
			send_to_ctrl_mem__msg = template_c__send_to_ctrl_mem__msg;
			send_to_ctrl_mem__val = template_c__send_to_ctrl_mem__val;
		end
		template_c__send_to_ctrl_mem__rdy = send_to_ctrl_mem__rdy;
		if (basicfu_a__send_to_ctrl_mem__val) begin
			send_to_ctrl_mem__msg = basicfu_a__send_to_ctrl_mem__msg;
			send_to_ctrl_mem__val = basicfu_a__send_to_ctrl_mem__val;
		end
		basicfu_a__send_to_ctrl_mem__rdy = send_to_ctrl_mem__rdy;
		if (basicfu_b__send_to_ctrl_mem__val) begin
			send_to_ctrl_mem__msg = basicfu_b__send_to_ctrl_mem__msg;
			send_to_ctrl_mem__val = basicfu_b__send_to_ctrl_mem__val;
		end
		basicfu_b__send_to_ctrl_mem__rdy = send_to_ctrl_mem__rdy;
		if (basicfu_c__send_to_ctrl_mem__val) begin
			send_to_ctrl_mem__msg = basicfu_c__send_to_ctrl_mem__msg;
			send_to_ctrl_mem__val = basicfu_c__send_to_ctrl_mem__val;
		end
		basicfu_c__send_to_ctrl_mem__rdy = send_to_ctrl_mem__rdy;
		if (basicfu_d__send_to_ctrl_mem__val) begin
			send_to_ctrl_mem__msg = basicfu_d__send_to_ctrl_mem__msg;
			send_to_ctrl_mem__val = basicfu_d__send_to_ctrl_mem__val;
		end
		basicfu_d__send_to_ctrl_mem__rdy = send_to_ctrl_mem__rdy;
		if (basicfu_e__send_to_ctrl_mem__val) begin
			send_to_ctrl_mem__msg = basicfu_e__send_to_ctrl_mem__msg;
			send_to_ctrl_mem__val = basicfu_e__send_to_ctrl_mem__val;
		end
		basicfu_e__send_to_ctrl_mem__rdy = send_to_ctrl_mem__rdy;
	end
	always @(*) begin : ground_streaming
		if (_sv2v_0)
			;
		recv_pkt_from_controller__rdy = 1'd0;
	end
	always @(*) begin : route_and_aggregate
		if (_sv2v_0)
			;
		template_a__recv_opt__val = 1'd0;
		template_a__recv_opt__msg = recv_opt__msg;
		template_a__recv_const__val = 1'd0;
		template_a__recv_const__msg = recv_const__msg;
		recv_opt_rdy_vec[3'd0] = 1'd0;
		recv_const_rdy_vec[3'd0] = 1'd0;
		template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		template_a__recv_in__val[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd0][3'd0] = 1'd0;
		template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		template_a__recv_in__val[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd1][3'd0] = 1'd0;
		template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		template_a__recv_in__val[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd2][3'd0] = 1'd0;
		template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		template_a__recv_in__val[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd3][3'd0] = 1'd0;
		template_b__recv_opt__val = 1'd0;
		template_b__recv_opt__msg = recv_opt__msg;
		template_b__recv_const__val = 1'd0;
		template_b__recv_const__msg = recv_const__msg;
		recv_opt_rdy_vec[3'd1] = 1'd0;
		recv_const_rdy_vec[3'd1] = 1'd0;
		template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		template_b__recv_in__val[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd0][3'd1] = 1'd0;
		template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		template_b__recv_in__val[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd1][3'd1] = 1'd0;
		template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		template_b__recv_in__val[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd2][3'd1] = 1'd0;
		template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		template_b__recv_in__val[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd3][3'd1] = 1'd0;
		template_c__recv_opt__val = 1'd0;
		template_c__recv_opt__msg = recv_opt__msg;
		template_c__recv_const__val = 1'd0;
		template_c__recv_const__msg = recv_const__msg;
		recv_opt_rdy_vec[3'd2] = 1'd0;
		recv_const_rdy_vec[3'd2] = 1'd0;
		template_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		template_c__recv_in__val[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd0][3'd2] = 1'd0;
		template_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		template_c__recv_in__val[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd1][3'd2] = 1'd0;
		template_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		template_c__recv_in__val[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd2][3'd2] = 1'd0;
		template_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		template_c__recv_in__val[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd3][3'd2] = 1'd0;
		basicfu_a__recv_opt__val = 1'd0;
		basicfu_a__recv_opt__msg = recv_opt__msg;
		basicfu_a__recv_const__val = 1'd0;
		basicfu_a__recv_const__msg = recv_const__msg;
		recv_opt_rdy_vec[3'd3] = 1'd0;
		recv_const_rdy_vec[3'd3] = 1'd0;
		basicfu_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		basicfu_a__recv_in__val[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd0][3'd3] = 1'd0;
		basicfu_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		basicfu_a__recv_in__val[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd1][3'd3] = 1'd0;
		basicfu_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		basicfu_a__recv_in__val[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd2][3'd3] = 1'd0;
		basicfu_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		basicfu_a__recv_in__val[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd3][3'd3] = 1'd0;
		basicfu_b__recv_opt__val = 1'd0;
		basicfu_b__recv_opt__msg = recv_opt__msg;
		basicfu_b__recv_const__val = 1'd0;
		basicfu_b__recv_const__msg = recv_const__msg;
		recv_opt_rdy_vec[3'd4] = 1'd0;
		recv_const_rdy_vec[3'd4] = 1'd0;
		basicfu_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		basicfu_b__recv_in__val[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd0][3'd4] = 1'd0;
		basicfu_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		basicfu_b__recv_in__val[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd1][3'd4] = 1'd0;
		basicfu_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		basicfu_b__recv_in__val[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd2][3'd4] = 1'd0;
		basicfu_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		basicfu_b__recv_in__val[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd3][3'd4] = 1'd0;
		basicfu_c__recv_opt__val = 1'd0;
		basicfu_c__recv_opt__msg = recv_opt__msg;
		basicfu_c__recv_const__val = 1'd0;
		basicfu_c__recv_const__msg = recv_const__msg;
		recv_opt_rdy_vec[3'd5] = 1'd0;
		recv_const_rdy_vec[3'd5] = 1'd0;
		basicfu_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		basicfu_c__recv_in__val[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd0][3'd5] = 1'd0;
		basicfu_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		basicfu_c__recv_in__val[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd1][3'd5] = 1'd0;
		basicfu_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		basicfu_c__recv_in__val[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd2][3'd5] = 1'd0;
		basicfu_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		basicfu_c__recv_in__val[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd3][3'd5] = 1'd0;
		basicfu_d__recv_opt__val = 1'd0;
		basicfu_d__recv_opt__msg = recv_opt__msg;
		basicfu_d__recv_const__val = 1'd0;
		basicfu_d__recv_const__msg = recv_const__msg;
		recv_opt_rdy_vec[3'd6] = 1'd0;
		recv_const_rdy_vec[3'd6] = 1'd0;
		basicfu_d__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		basicfu_d__recv_in__val[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd0][3'd6] = 1'd0;
		basicfu_d__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		basicfu_d__recv_in__val[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd1][3'd6] = 1'd0;
		basicfu_d__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		basicfu_d__recv_in__val[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd2][3'd6] = 1'd0;
		basicfu_d__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		basicfu_d__recv_in__val[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd3][3'd6] = 1'd0;
		basicfu_e__recv_opt__val = 1'd0;
		basicfu_e__recv_opt__msg = recv_opt__msg;
		basicfu_e__recv_const__val = 1'd0;
		basicfu_e__recv_const__msg = recv_const__msg;
		recv_opt_rdy_vec[3'd7] = 1'd0;
		recv_const_rdy_vec[3'd7] = 1'd0;
		basicfu_e__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		basicfu_e__recv_in__val[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd0][3'd7] = 1'd0;
		basicfu_e__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		basicfu_e__recv_in__val[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd1][3'd7] = 1'd0;
		basicfu_e__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		basicfu_e__recv_in__val[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd2][3'd7] = 1'd0;
		basicfu_e__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		basicfu_e__recv_in__val[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd3][3'd7] = 1'd0;
		send_out__val[(1 - 1'd0) + 0+:1] = 1'd0;
		send_out__msg[((1 - 1'd0) + 0) * 19+:19] = 19'h00000;
		send_out__val[(1 - 1'd1) + 0+:1] = 1'd0;
		send_out__msg[((1 - 1'd1) + 0) * 19+:19] = 19'h00000;
		recv_opt__rdy = 1'd0;
		__tmpvar__route_and_aggregate_any_composite = 1'd0;
		if (template_a__is_composite_out)
			__tmpvar__route_and_aggregate_any_composite = 1'd1;
		if (template_b__is_composite_out)
			__tmpvar__route_and_aggregate_any_composite = 1'd1;
		if (template_c__is_composite_out)
			__tmpvar__route_and_aggregate_any_composite = 1'd1;
		if (__tmpvar__route_and_aggregate_any_composite) begin
			if (template_a__is_composite_out) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (template_b__is_composite_out) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (template_c__is_composite_out) begin
				template_c__recv_opt__val = recv_opt__val;
				template_c__recv_opt__msg = recv_opt__msg;
				template_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd2] = template_c__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd2] = template_c__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd2] = template_c__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd2] = template_c__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_c__recv_const__msg = recv_const__msg;
				template_c__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd2] = template_c__recv_const__rdy;
				recv_opt_rdy_vec[3'd2] = template_c__recv_opt__rdy;
			end
		end
		else if (recv_opt__val & (prologue_count_inport == 3'd0)) begin
			if (recv_opt__msg[142-:7] == 7'd90) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd91) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd92) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd93) begin
				template_c__recv_opt__val = recv_opt__val;
				template_c__recv_opt__msg = recv_opt__msg;
				template_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd2] = template_c__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd2] = template_c__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd2] = template_c__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd2] = template_c__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_c__recv_const__msg = recv_const__msg;
				template_c__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd2] = template_c__recv_const__rdy;
				recv_opt_rdy_vec[3'd2] = template_c__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd94) begin
				template_c__recv_opt__val = recv_opt__val;
				template_c__recv_opt__msg = recv_opt__msg;
				template_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd2] = template_c__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd2] = template_c__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd2] = template_c__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd2] = template_c__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_c__recv_const__msg = recv_const__msg;
				template_c__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd2] = template_c__recv_const__rdy;
				recv_opt_rdy_vec[3'd2] = template_c__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd95) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd96) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd2) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd12) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd13) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd14) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd16) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd25) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd28) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd33) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd45) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd46) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd47) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd58) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd60) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd61) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd62) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd63) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd84) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd5) begin
				basicfu_b__recv_opt__val = recv_opt__val;
				basicfu_b__recv_opt__msg = recv_opt__msg;
				basicfu_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd4] = basicfu_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd4] = basicfu_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd4] = basicfu_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd4] = basicfu_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_b__recv_const__msg = recv_const__msg;
				basicfu_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd4] = basicfu_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd4] = basicfu_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd6) begin
				basicfu_b__recv_opt__val = recv_opt__val;
				basicfu_b__recv_opt__msg = recv_opt__msg;
				basicfu_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd4] = basicfu_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd4] = basicfu_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd4] = basicfu_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd4] = basicfu_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_b__recv_const__msg = recv_const__msg;
				basicfu_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd4] = basicfu_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd4] = basicfu_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd7) begin
				basicfu_a__recv_opt__val = recv_opt__val;
				basicfu_a__recv_opt__msg = recv_opt__msg;
				basicfu_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd3] = basicfu_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd3] = basicfu_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd3] = basicfu_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd3] = basicfu_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_a__recv_const__msg = recv_const__msg;
				basicfu_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd3] = basicfu_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd3] = basicfu_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd8) begin
				basicfu_c__recv_opt__val = recv_opt__val;
				basicfu_c__recv_opt__msg = recv_opt__msg;
				basicfu_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_c__recv_const__msg = recv_const__msg;
				basicfu_c__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd5] = basicfu_c__recv_const__rdy;
				recv_opt_rdy_vec[3'd5] = basicfu_c__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd9) begin
				basicfu_c__recv_opt__val = recv_opt__val;
				basicfu_c__recv_opt__msg = recv_opt__msg;
				basicfu_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_c__recv_const__msg = recv_const__msg;
				basicfu_c__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd5] = basicfu_c__recv_const__rdy;
				recv_opt_rdy_vec[3'd5] = basicfu_c__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd10) begin
				basicfu_c__recv_opt__val = recv_opt__val;
				basicfu_c__recv_opt__msg = recv_opt__msg;
				basicfu_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_c__recv_const__msg = recv_const__msg;
				basicfu_c__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd5] = basicfu_c__recv_const__rdy;
				recv_opt_rdy_vec[3'd5] = basicfu_c__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd11) begin
				basicfu_c__recv_opt__val = recv_opt__val;
				basicfu_c__recv_opt__msg = recv_opt__msg;
				basicfu_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_c__recv_const__msg = recv_const__msg;
				basicfu_c__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd5] = basicfu_c__recv_const__rdy;
				recv_opt_rdy_vec[3'd5] = basicfu_c__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd27) begin
				basicfu_d__recv_opt__val = recv_opt__val;
				basicfu_d__recv_opt__msg = recv_opt__msg;
				basicfu_d__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_d__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd6] = basicfu_d__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_d__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_d__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd6] = basicfu_d__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_d__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_d__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd6] = basicfu_d__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_d__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_d__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd6] = basicfu_d__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_d__recv_const__msg = recv_const__msg;
				basicfu_d__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd6] = basicfu_d__recv_const__rdy;
				recv_opt_rdy_vec[3'd6] = basicfu_d__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd29) begin
				basicfu_a__recv_opt__val = recv_opt__val;
				basicfu_a__recv_opt__msg = recv_opt__msg;
				basicfu_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd3] = basicfu_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd3] = basicfu_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd3] = basicfu_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd3] = basicfu_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_a__recv_const__msg = recv_const__msg;
				basicfu_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd3] = basicfu_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd3] = basicfu_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd35) begin
				basicfu_e__recv_opt__val = recv_opt__val;
				basicfu_e__recv_opt__msg = recv_opt__msg;
				basicfu_e__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_e__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd7] = basicfu_e__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_e__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_e__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd7] = basicfu_e__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_e__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_e__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd7] = basicfu_e__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_e__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_e__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd7] = basicfu_e__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_e__recv_const__msg = recv_const__msg;
				basicfu_e__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd7] = basicfu_e__recv_const__rdy;
				recv_opt_rdy_vec[3'd7] = basicfu_e__recv_opt__rdy;
			end
		end
		recv_opt__rdy = |recv_opt_rdy_vec | (prologue_count_inport != 3'd0);
		recv_in__rdy[(3 - 2'd0) + 0+:1] = |recv_in_rdy_vec[2'd0];
		recv_in__rdy[(3 - 2'd1) + 0+:1] = |recv_in_rdy_vec[2'd1];
		recv_in__rdy[(3 - 2'd2) + 0+:1] = |recv_in_rdy_vec[2'd2];
		recv_in__rdy[(3 - 2'd3) + 0+:1] = |recv_in_rdy_vec[2'd3];
		recv_const__rdy = |recv_const_rdy_vec;
		if (template_a__send_out__val[(1 - 1'd0) + 0+:1]) begin
			send_out__msg[((1 - 1'd0) + 0) * 19+:19] = template_a__send_out__msg[((1 - 1'd0) + 0) * 19+:19];
			send_out__val[(1 - 1'd0) + 0+:1] = template_a__send_out__val[(1 - 1'd0) + 0+:1];
		end
		template_a__send_out__rdy[(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		if (template_a__send_out__val[(1 - 1'd1) + 0+:1]) begin
			send_out__msg[((1 - 1'd1) + 0) * 19+:19] = template_a__send_out__msg[((1 - 1'd1) + 0) * 19+:19];
			send_out__val[(1 - 1'd1) + 0+:1] = template_a__send_out__val[(1 - 1'd1) + 0+:1];
		end
		template_a__send_out__rdy[(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		if (template_b__send_out__val[(1 - 1'd0) + 0+:1]) begin
			send_out__msg[((1 - 1'd0) + 0) * 19+:19] = template_b__send_out__msg[((1 - 1'd0) + 0) * 19+:19];
			send_out__val[(1 - 1'd0) + 0+:1] = template_b__send_out__val[(1 - 1'd0) + 0+:1];
		end
		template_b__send_out__rdy[(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		if (template_b__send_out__val[(1 - 1'd1) + 0+:1]) begin
			send_out__msg[((1 - 1'd1) + 0) * 19+:19] = template_b__send_out__msg[((1 - 1'd1) + 0) * 19+:19];
			send_out__val[(1 - 1'd1) + 0+:1] = template_b__send_out__val[(1 - 1'd1) + 0+:1];
		end
		template_b__send_out__rdy[(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		if (template_c__send_out__val[(1 - 1'd0) + 0+:1]) begin
			send_out__msg[((1 - 1'd0) + 0) * 19+:19] = template_c__send_out__msg[((1 - 1'd0) + 0) * 19+:19];
			send_out__val[(1 - 1'd0) + 0+:1] = template_c__send_out__val[(1 - 1'd0) + 0+:1];
		end
		template_c__send_out__rdy[(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		if (template_c__send_out__val[(1 - 1'd1) + 0+:1]) begin
			send_out__msg[((1 - 1'd1) + 0) * 19+:19] = template_c__send_out__msg[((1 - 1'd1) + 0) * 19+:19];
			send_out__val[(1 - 1'd1) + 0+:1] = template_c__send_out__val[(1 - 1'd1) + 0+:1];
		end
		template_c__send_out__rdy[(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		if (basicfu_a__send_out__val[(1 - 1'd0) + 0+:1]) begin
			send_out__msg[((1 - 1'd0) + 0) * 19+:19] = basicfu_a__send_out__msg[((1 - 1'd0) + 0) * 19+:19];
			send_out__val[(1 - 1'd0) + 0+:1] = basicfu_a__send_out__val[(1 - 1'd0) + 0+:1];
		end
		basicfu_a__send_out__rdy[(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		if (basicfu_a__send_out__val[(1 - 1'd1) + 0+:1]) begin
			send_out__msg[((1 - 1'd1) + 0) * 19+:19] = basicfu_a__send_out__msg[((1 - 1'd1) + 0) * 19+:19];
			send_out__val[(1 - 1'd1) + 0+:1] = basicfu_a__send_out__val[(1 - 1'd1) + 0+:1];
		end
		basicfu_a__send_out__rdy[(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		if (basicfu_b__send_out__val[(1 - 1'd0) + 0+:1]) begin
			send_out__msg[((1 - 1'd0) + 0) * 19+:19] = basicfu_b__send_out__msg[((1 - 1'd0) + 0) * 19+:19];
			send_out__val[(1 - 1'd0) + 0+:1] = basicfu_b__send_out__val[(1 - 1'd0) + 0+:1];
		end
		basicfu_b__send_out__rdy[(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		if (basicfu_b__send_out__val[(1 - 1'd1) + 0+:1]) begin
			send_out__msg[((1 - 1'd1) + 0) * 19+:19] = basicfu_b__send_out__msg[((1 - 1'd1) + 0) * 19+:19];
			send_out__val[(1 - 1'd1) + 0+:1] = basicfu_b__send_out__val[(1 - 1'd1) + 0+:1];
		end
		basicfu_b__send_out__rdy[(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		if (basicfu_c__send_out__val[(1 - 1'd0) + 0+:1]) begin
			send_out__msg[((1 - 1'd0) + 0) * 19+:19] = basicfu_c__send_out__msg[((1 - 1'd0) + 0) * 19+:19];
			send_out__val[(1 - 1'd0) + 0+:1] = basicfu_c__send_out__val[(1 - 1'd0) + 0+:1];
		end
		basicfu_c__send_out__rdy[(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		if (basicfu_c__send_out__val[(1 - 1'd1) + 0+:1]) begin
			send_out__msg[((1 - 1'd1) + 0) * 19+:19] = basicfu_c__send_out__msg[((1 - 1'd1) + 0) * 19+:19];
			send_out__val[(1 - 1'd1) + 0+:1] = basicfu_c__send_out__val[(1 - 1'd1) + 0+:1];
		end
		basicfu_c__send_out__rdy[(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		if (basicfu_d__send_out__val[(1 - 1'd0) + 0+:1]) begin
			send_out__msg[((1 - 1'd0) + 0) * 19+:19] = basicfu_d__send_out__msg[((1 - 1'd0) + 0) * 19+:19];
			send_out__val[(1 - 1'd0) + 0+:1] = basicfu_d__send_out__val[(1 - 1'd0) + 0+:1];
		end
		basicfu_d__send_out__rdy[(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		if (basicfu_d__send_out__val[(1 - 1'd1) + 0+:1]) begin
			send_out__msg[((1 - 1'd1) + 0) * 19+:19] = basicfu_d__send_out__msg[((1 - 1'd1) + 0) * 19+:19];
			send_out__val[(1 - 1'd1) + 0+:1] = basicfu_d__send_out__val[(1 - 1'd1) + 0+:1];
		end
		basicfu_d__send_out__rdy[(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		if (basicfu_e__send_out__val[(1 - 1'd0) + 0+:1]) begin
			send_out__msg[((1 - 1'd0) + 0) * 19+:19] = basicfu_e__send_out__msg[((1 - 1'd0) + 0) * 19+:19];
			send_out__val[(1 - 1'd0) + 0+:1] = basicfu_e__send_out__val[(1 - 1'd0) + 0+:1];
		end
		basicfu_e__send_out__rdy[(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		if (basicfu_e__send_out__val[(1 - 1'd1) + 0+:1]) begin
			send_out__msg[((1 - 1'd1) + 0) * 19+:19] = basicfu_e__send_out__msg[((1 - 1'd1) + 0) * 19+:19];
			send_out__val[(1 - 1'd1) + 0+:1] = basicfu_e__send_out__val[(1 - 1'd1) + 0+:1];
		end
		basicfu_e__send_out__rdy[(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
	end
	assign template_a__clk = clk;
	assign template_a__reset = reset;
	assign template_b__clk = clk;
	assign template_b__reset = reset;
	assign template_c__clk = clk;
	assign template_c__reset = reset;
	assign basicfu_a__clk = clk;
	assign basicfu_a__reset = reset;
	assign basicfu_b__clk = clk;
	assign basicfu_b__reset = reset;
	assign basicfu_c__clk = clk;
	assign basicfu_c__reset = reset;
	assign basicfu_d__clk = clk;
	assign basicfu_d__reset = reset;
	assign basicfu_e__clk = clk;
	assign basicfu_e__reset = reset;
	assign to_mem_raddr__msg[112+:8] = template_a__to_mem_raddr__msg[24+:8];
	assign template_a__to_mem_raddr__rdy[3+:1] = to_mem_raddr__rdy[14+:1];
	assign to_mem_raddr__val[14+:1] = template_a__to_mem_raddr__val[3+:1];
	assign template_a__from_mem_rdata__msg[57+:19] = from_mem_rdata__msg[266+:19];
	assign from_mem_rdata__rdy[14+:1] = template_a__from_mem_rdata__rdy[3+:1];
	assign template_a__from_mem_rdata__val[3+:1] = from_mem_rdata__val[14+:1];
	assign to_mem_waddr__msg[112+:8] = template_a__to_mem_waddr__msg[24+:8];
	assign template_a__to_mem_waddr__rdy[3+:1] = to_mem_waddr__rdy[14+:1];
	assign to_mem_waddr__val[14+:1] = template_a__to_mem_waddr__val[3+:1];
	assign to_mem_wdata__msg[266+:19] = template_a__to_mem_wdata__msg[57+:19];
	assign template_a__to_mem_wdata__rdy[3+:1] = to_mem_wdata__rdy[14+:1];
	assign to_mem_wdata__val[14+:1] = template_a__to_mem_wdata__val[3+:1];
	assign template_a__clear[3+:1] = clear[14+:1];
	assign to_mem_raddr__msg[104+:8] = template_a__to_mem_raddr__msg[16+:8];
	assign template_a__to_mem_raddr__rdy[2+:1] = to_mem_raddr__rdy[13+:1];
	assign to_mem_raddr__val[13+:1] = template_a__to_mem_raddr__val[2+:1];
	assign template_a__from_mem_rdata__msg[38+:19] = from_mem_rdata__msg[247+:19];
	assign from_mem_rdata__rdy[13+:1] = template_a__from_mem_rdata__rdy[2+:1];
	assign template_a__from_mem_rdata__val[2+:1] = from_mem_rdata__val[13+:1];
	assign to_mem_waddr__msg[104+:8] = template_a__to_mem_waddr__msg[16+:8];
	assign template_a__to_mem_waddr__rdy[2+:1] = to_mem_waddr__rdy[13+:1];
	assign to_mem_waddr__val[13+:1] = template_a__to_mem_waddr__val[2+:1];
	assign to_mem_wdata__msg[247+:19] = template_a__to_mem_wdata__msg[38+:19];
	assign template_a__to_mem_wdata__rdy[2+:1] = to_mem_wdata__rdy[13+:1];
	assign to_mem_wdata__val[13+:1] = template_a__to_mem_wdata__val[2+:1];
	assign template_a__clear[2+:1] = clear[13+:1];
	assign to_mem_raddr__msg[96+:8] = template_a__to_mem_raddr__msg[8+:8];
	assign template_a__to_mem_raddr__rdy[1+:1] = to_mem_raddr__rdy[12+:1];
	assign to_mem_raddr__val[12+:1] = template_a__to_mem_raddr__val[1+:1];
	assign template_a__from_mem_rdata__msg[19+:19] = from_mem_rdata__msg[228+:19];
	assign from_mem_rdata__rdy[12+:1] = template_a__from_mem_rdata__rdy[1+:1];
	assign template_a__from_mem_rdata__val[1+:1] = from_mem_rdata__val[12+:1];
	assign to_mem_waddr__msg[96+:8] = template_a__to_mem_waddr__msg[8+:8];
	assign template_a__to_mem_waddr__rdy[1+:1] = to_mem_waddr__rdy[12+:1];
	assign to_mem_waddr__val[12+:1] = template_a__to_mem_waddr__val[1+:1];
	assign to_mem_wdata__msg[228+:19] = template_a__to_mem_wdata__msg[19+:19];
	assign template_a__to_mem_wdata__rdy[1+:1] = to_mem_wdata__rdy[12+:1];
	assign to_mem_wdata__val[12+:1] = template_a__to_mem_wdata__val[1+:1];
	assign template_a__clear[1+:1] = clear[12+:1];
	assign to_mem_raddr__msg[88+:8] = template_a__to_mem_raddr__msg[0+:8];
	assign template_a__to_mem_raddr__rdy[0+:1] = to_mem_raddr__rdy[11+:1];
	assign to_mem_raddr__val[11+:1] = template_a__to_mem_raddr__val[0+:1];
	assign template_a__from_mem_rdata__msg[0+:19] = from_mem_rdata__msg[209+:19];
	assign from_mem_rdata__rdy[11+:1] = template_a__from_mem_rdata__rdy[0+:1];
	assign template_a__from_mem_rdata__val[0+:1] = from_mem_rdata__val[11+:1];
	assign to_mem_waddr__msg[88+:8] = template_a__to_mem_waddr__msg[0+:8];
	assign template_a__to_mem_waddr__rdy[0+:1] = to_mem_waddr__rdy[11+:1];
	assign to_mem_waddr__val[11+:1] = template_a__to_mem_waddr__val[0+:1];
	assign to_mem_wdata__msg[209+:19] = template_a__to_mem_wdata__msg[0+:19];
	assign template_a__to_mem_wdata__rdy[0+:1] = to_mem_wdata__rdy[11+:1];
	assign to_mem_wdata__val[11+:1] = template_a__to_mem_wdata__val[0+:1];
	assign template_a__clear[0+:1] = clear[11+:1];
	assign to_mem_raddr__msg[80+:8] = template_b__to_mem_raddr__msg[16+:8];
	assign template_b__to_mem_raddr__rdy[2+:1] = to_mem_raddr__rdy[10+:1];
	assign to_mem_raddr__val[10+:1] = template_b__to_mem_raddr__val[2+:1];
	assign template_b__from_mem_rdata__msg[38+:19] = from_mem_rdata__msg[190+:19];
	assign from_mem_rdata__rdy[10+:1] = template_b__from_mem_rdata__rdy[2+:1];
	assign template_b__from_mem_rdata__val[2+:1] = from_mem_rdata__val[10+:1];
	assign to_mem_waddr__msg[80+:8] = template_b__to_mem_waddr__msg[16+:8];
	assign template_b__to_mem_waddr__rdy[2+:1] = to_mem_waddr__rdy[10+:1];
	assign to_mem_waddr__val[10+:1] = template_b__to_mem_waddr__val[2+:1];
	assign to_mem_wdata__msg[190+:19] = template_b__to_mem_wdata__msg[38+:19];
	assign template_b__to_mem_wdata__rdy[2+:1] = to_mem_wdata__rdy[10+:1];
	assign to_mem_wdata__val[10+:1] = template_b__to_mem_wdata__val[2+:1];
	assign template_b__clear[2+:1] = clear[10+:1];
	assign to_mem_raddr__msg[72+:8] = template_b__to_mem_raddr__msg[8+:8];
	assign template_b__to_mem_raddr__rdy[1+:1] = to_mem_raddr__rdy[9+:1];
	assign to_mem_raddr__val[9+:1] = template_b__to_mem_raddr__val[1+:1];
	assign template_b__from_mem_rdata__msg[19+:19] = from_mem_rdata__msg[171+:19];
	assign from_mem_rdata__rdy[9+:1] = template_b__from_mem_rdata__rdy[1+:1];
	assign template_b__from_mem_rdata__val[1+:1] = from_mem_rdata__val[9+:1];
	assign to_mem_waddr__msg[72+:8] = template_b__to_mem_waddr__msg[8+:8];
	assign template_b__to_mem_waddr__rdy[1+:1] = to_mem_waddr__rdy[9+:1];
	assign to_mem_waddr__val[9+:1] = template_b__to_mem_waddr__val[1+:1];
	assign to_mem_wdata__msg[171+:19] = template_b__to_mem_wdata__msg[19+:19];
	assign template_b__to_mem_wdata__rdy[1+:1] = to_mem_wdata__rdy[9+:1];
	assign to_mem_wdata__val[9+:1] = template_b__to_mem_wdata__val[1+:1];
	assign template_b__clear[1+:1] = clear[9+:1];
	assign to_mem_raddr__msg[64+:8] = template_b__to_mem_raddr__msg[0+:8];
	assign template_b__to_mem_raddr__rdy[0+:1] = to_mem_raddr__rdy[8+:1];
	assign to_mem_raddr__val[8+:1] = template_b__to_mem_raddr__val[0+:1];
	assign template_b__from_mem_rdata__msg[0+:19] = from_mem_rdata__msg[152+:19];
	assign from_mem_rdata__rdy[8+:1] = template_b__from_mem_rdata__rdy[0+:1];
	assign template_b__from_mem_rdata__val[0+:1] = from_mem_rdata__val[8+:1];
	assign to_mem_waddr__msg[64+:8] = template_b__to_mem_waddr__msg[0+:8];
	assign template_b__to_mem_waddr__rdy[0+:1] = to_mem_waddr__rdy[8+:1];
	assign to_mem_waddr__val[8+:1] = template_b__to_mem_waddr__val[0+:1];
	assign to_mem_wdata__msg[152+:19] = template_b__to_mem_wdata__msg[0+:19];
	assign template_b__to_mem_wdata__rdy[0+:1] = to_mem_wdata__rdy[8+:1];
	assign to_mem_wdata__val[8+:1] = template_b__to_mem_wdata__val[0+:1];
	assign template_b__clear[0+:1] = clear[8+:1];
	assign to_mem_raddr__msg[56+:8] = template_c__to_mem_raddr__msg[16+:8];
	assign template_c__to_mem_raddr__rdy[2+:1] = to_mem_raddr__rdy[7+:1];
	assign to_mem_raddr__val[7+:1] = template_c__to_mem_raddr__val[2+:1];
	assign template_c__from_mem_rdata__msg[38+:19] = from_mem_rdata__msg[133+:19];
	assign from_mem_rdata__rdy[7+:1] = template_c__from_mem_rdata__rdy[2+:1];
	assign template_c__from_mem_rdata__val[2+:1] = from_mem_rdata__val[7+:1];
	assign to_mem_waddr__msg[56+:8] = template_c__to_mem_waddr__msg[16+:8];
	assign template_c__to_mem_waddr__rdy[2+:1] = to_mem_waddr__rdy[7+:1];
	assign to_mem_waddr__val[7+:1] = template_c__to_mem_waddr__val[2+:1];
	assign to_mem_wdata__msg[133+:19] = template_c__to_mem_wdata__msg[38+:19];
	assign template_c__to_mem_wdata__rdy[2+:1] = to_mem_wdata__rdy[7+:1];
	assign to_mem_wdata__val[7+:1] = template_c__to_mem_wdata__val[2+:1];
	assign template_c__clear[2+:1] = clear[7+:1];
	assign to_mem_raddr__msg[48+:8] = template_c__to_mem_raddr__msg[8+:8];
	assign template_c__to_mem_raddr__rdy[1+:1] = to_mem_raddr__rdy[6+:1];
	assign to_mem_raddr__val[6+:1] = template_c__to_mem_raddr__val[1+:1];
	assign template_c__from_mem_rdata__msg[19+:19] = from_mem_rdata__msg[114+:19];
	assign from_mem_rdata__rdy[6+:1] = template_c__from_mem_rdata__rdy[1+:1];
	assign template_c__from_mem_rdata__val[1+:1] = from_mem_rdata__val[6+:1];
	assign to_mem_waddr__msg[48+:8] = template_c__to_mem_waddr__msg[8+:8];
	assign template_c__to_mem_waddr__rdy[1+:1] = to_mem_waddr__rdy[6+:1];
	assign to_mem_waddr__val[6+:1] = template_c__to_mem_waddr__val[1+:1];
	assign to_mem_wdata__msg[114+:19] = template_c__to_mem_wdata__msg[19+:19];
	assign template_c__to_mem_wdata__rdy[1+:1] = to_mem_wdata__rdy[6+:1];
	assign to_mem_wdata__val[6+:1] = template_c__to_mem_wdata__val[1+:1];
	assign template_c__clear[1+:1] = clear[6+:1];
	assign to_mem_raddr__msg[40+:8] = template_c__to_mem_raddr__msg[0+:8];
	assign template_c__to_mem_raddr__rdy[0+:1] = to_mem_raddr__rdy[5+:1];
	assign to_mem_raddr__val[5+:1] = template_c__to_mem_raddr__val[0+:1];
	assign template_c__from_mem_rdata__msg[0+:19] = from_mem_rdata__msg[95+:19];
	assign from_mem_rdata__rdy[5+:1] = template_c__from_mem_rdata__rdy[0+:1];
	assign template_c__from_mem_rdata__val[0+:1] = from_mem_rdata__val[5+:1];
	assign to_mem_waddr__msg[40+:8] = template_c__to_mem_waddr__msg[0+:8];
	assign template_c__to_mem_waddr__rdy[0+:1] = to_mem_waddr__rdy[5+:1];
	assign to_mem_waddr__val[5+:1] = template_c__to_mem_waddr__val[0+:1];
	assign to_mem_wdata__msg[95+:19] = template_c__to_mem_wdata__msg[0+:19];
	assign template_c__to_mem_wdata__rdy[0+:1] = to_mem_wdata__rdy[5+:1];
	assign to_mem_wdata__val[5+:1] = template_c__to_mem_wdata__val[0+:1];
	assign template_c__clear[0+:1] = clear[5+:1];
	assign to_mem_raddr__msg[32+:8] = basicfu_a__to_mem_raddr__msg;
	assign basicfu_a__to_mem_raddr__rdy = to_mem_raddr__rdy[4+:1];
	assign to_mem_raddr__val[4+:1] = basicfu_a__to_mem_raddr__val;
	assign basicfu_a__from_mem_rdata__msg = from_mem_rdata__msg[76+:19];
	assign from_mem_rdata__rdy[4+:1] = basicfu_a__from_mem_rdata__rdy;
	assign basicfu_a__from_mem_rdata__val = from_mem_rdata__val[4+:1];
	assign to_mem_waddr__msg[32+:8] = basicfu_a__to_mem_waddr__msg;
	assign basicfu_a__to_mem_waddr__rdy = to_mem_waddr__rdy[4+:1];
	assign to_mem_waddr__val[4+:1] = basicfu_a__to_mem_waddr__val;
	assign to_mem_wdata__msg[76+:19] = basicfu_a__to_mem_wdata__msg;
	assign basicfu_a__to_mem_wdata__rdy = to_mem_wdata__rdy[4+:1];
	assign to_mem_wdata__val[4+:1] = basicfu_a__to_mem_wdata__val;
	assign basicfu_a__clear = clear[4+:1];
	assign to_mem_raddr__msg[24+:8] = basicfu_b__to_mem_raddr__msg;
	assign basicfu_b__to_mem_raddr__rdy = to_mem_raddr__rdy[3+:1];
	assign to_mem_raddr__val[3+:1] = basicfu_b__to_mem_raddr__val;
	assign basicfu_b__from_mem_rdata__msg = from_mem_rdata__msg[57+:19];
	assign from_mem_rdata__rdy[3+:1] = basicfu_b__from_mem_rdata__rdy;
	assign basicfu_b__from_mem_rdata__val = from_mem_rdata__val[3+:1];
	assign to_mem_waddr__msg[24+:8] = basicfu_b__to_mem_waddr__msg;
	assign basicfu_b__to_mem_waddr__rdy = to_mem_waddr__rdy[3+:1];
	assign to_mem_waddr__val[3+:1] = basicfu_b__to_mem_waddr__val;
	assign to_mem_wdata__msg[57+:19] = basicfu_b__to_mem_wdata__msg;
	assign basicfu_b__to_mem_wdata__rdy = to_mem_wdata__rdy[3+:1];
	assign to_mem_wdata__val[3+:1] = basicfu_b__to_mem_wdata__val;
	assign basicfu_b__clear = clear[3+:1];
	assign to_mem_raddr__msg[16+:8] = basicfu_c__to_mem_raddr__msg;
	assign basicfu_c__to_mem_raddr__rdy = to_mem_raddr__rdy[2+:1];
	assign to_mem_raddr__val[2+:1] = basicfu_c__to_mem_raddr__val;
	assign basicfu_c__from_mem_rdata__msg = from_mem_rdata__msg[38+:19];
	assign from_mem_rdata__rdy[2+:1] = basicfu_c__from_mem_rdata__rdy;
	assign basicfu_c__from_mem_rdata__val = from_mem_rdata__val[2+:1];
	assign to_mem_waddr__msg[16+:8] = basicfu_c__to_mem_waddr__msg;
	assign basicfu_c__to_mem_waddr__rdy = to_mem_waddr__rdy[2+:1];
	assign to_mem_waddr__val[2+:1] = basicfu_c__to_mem_waddr__val;
	assign to_mem_wdata__msg[38+:19] = basicfu_c__to_mem_wdata__msg;
	assign basicfu_c__to_mem_wdata__rdy = to_mem_wdata__rdy[2+:1];
	assign to_mem_wdata__val[2+:1] = basicfu_c__to_mem_wdata__val;
	assign basicfu_c__clear = clear[2+:1];
	assign to_mem_raddr__msg[8+:8] = basicfu_d__to_mem_raddr__msg;
	assign basicfu_d__to_mem_raddr__rdy = to_mem_raddr__rdy[1+:1];
	assign to_mem_raddr__val[1+:1] = basicfu_d__to_mem_raddr__val;
	assign basicfu_d__from_mem_rdata__msg = from_mem_rdata__msg[19+:19];
	assign from_mem_rdata__rdy[1+:1] = basicfu_d__from_mem_rdata__rdy;
	assign basicfu_d__from_mem_rdata__val = from_mem_rdata__val[1+:1];
	assign to_mem_waddr__msg[8+:8] = basicfu_d__to_mem_waddr__msg;
	assign basicfu_d__to_mem_waddr__rdy = to_mem_waddr__rdy[1+:1];
	assign to_mem_waddr__val[1+:1] = basicfu_d__to_mem_waddr__val;
	assign to_mem_wdata__msg[19+:19] = basicfu_d__to_mem_wdata__msg;
	assign basicfu_d__to_mem_wdata__rdy = to_mem_wdata__rdy[1+:1];
	assign to_mem_wdata__val[1+:1] = basicfu_d__to_mem_wdata__val;
	assign basicfu_d__clear = clear[1+:1];
	assign to_mem_raddr__msg[0+:8] = basicfu_e__to_mem_raddr__msg;
	assign basicfu_e__to_mem_raddr__rdy = to_mem_raddr__rdy[0+:1];
	assign to_mem_raddr__val[0+:1] = basicfu_e__to_mem_raddr__val;
	assign basicfu_e__from_mem_rdata__msg = from_mem_rdata__msg[0+:19];
	assign from_mem_rdata__rdy[0+:1] = basicfu_e__from_mem_rdata__rdy;
	assign basicfu_e__from_mem_rdata__val = from_mem_rdata__val[0+:1];
	assign to_mem_waddr__msg[0+:8] = basicfu_e__to_mem_waddr__msg;
	assign basicfu_e__to_mem_waddr__rdy = to_mem_waddr__rdy[0+:1];
	assign to_mem_waddr__val[0+:1] = basicfu_e__to_mem_waddr__val;
	assign to_mem_wdata__msg[0+:19] = basicfu_e__to_mem_wdata__msg;
	assign basicfu_e__to_mem_wdata__rdy = to_mem_wdata__rdy[0+:1];
	assign to_mem_wdata__val[0+:1] = basicfu_e__to_mem_wdata__val;
	assign basicfu_e__clear = clear[0+:1];
	assign template_a__tile_id = tile_id;
	assign template_a__ctrl_addr_inport = ctrl_addr_inport;
	assign template_a__prologue_count_inport = prologue_count_inport;
	assign template_b__tile_id = tile_id;
	assign template_b__ctrl_addr_inport = ctrl_addr_inport;
	assign template_b__prologue_count_inport = prologue_count_inport;
	assign template_c__tile_id = tile_id;
	assign template_c__ctrl_addr_inport = ctrl_addr_inport;
	assign template_c__prologue_count_inport = prologue_count_inport;
	assign basicfu_a__ctrl_addr_inport = ctrl_addr_inport;
	assign basicfu_b__ctrl_addr_inport = ctrl_addr_inport;
	assign basicfu_c__ctrl_addr_inport = ctrl_addr_inport;
	assign basicfu_d__ctrl_addr_inport = ctrl_addr_inport;
	assign basicfu_e__ctrl_addr_inport = ctrl_addr_inport;
	initial _sv2v_0 = 0;
endmodule
module CrossbarRTL__115b6fc3183e8f59 (
	cgra_id,
	clear,
	clk,
	compute_done,
	crossbar_id,
	crossbar_outport,
	ctrl_addr_inport,
	prologue_count_inport,
	reset,
	tile_id,
	recv_data__msg,
	recv_data__rdy,
	recv_data__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_data__msg,
	send_data__rdy,
	send_data__val
);
	reg _sv2v_0;
	input wire [0:0] cgra_id;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [0:0] compute_done;
	input wire [0:0] crossbar_id;
	input wire [23:0] crossbar_outport;
	input wire [3:0] ctrl_addr_inport;
	input wire [95:0] prologue_count_inport;
	input wire [0:0] reset;
	input wire [4:0] tile_id;
	input wire [37:0] recv_data__msg;
	output reg [1:0] recv_data__rdy;
	input wire [1:0] recv_data__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [227:0] send_data__msg;
	input wire [11:0] send_data__rdy;
	output reg [11:0] send_data__val;
	localparam [1:0] __const__num_inports_at_update_signal = 2'd2;
	localparam [3:0] __const__num_outports_at_update_signal = 4'd12;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [4:0] __const__ctrl_mem_size_at_update_prologue_counter = 5'd16;
	localparam [1:0] __const__num_inports_at_update_prologue_counter = 2'd2;
	localparam [4:0] __const__ctrl_mem_size_at_update_prologue_counter_next = 5'd16;
	localparam [1:0] __const__num_inports_at_update_prologue_counter_next = 2'd2;
	localparam [3:0] __const__num_outports_at_update_prologue_counter_next = 4'd12;
	localparam [3:0] __const__num_outports_at_update_send_accepted_next = 4'd12;
	localparam [3:0] __const__num_outports_at_update_prologue_allowing_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_prologue_or_valid_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_in_dir_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_rdy_vector = 4'd12;
	localparam [3:0] __const__outport_towards_local_base_id_at_update_rdy_vector = 4'd8;
	localparam [3:0] __const__num_outports_at_update_valid_vector = 4'd12;
	localparam [1:0] __const__num_inports_at_update_recv_required_vector = 2'd2;
	localparam [3:0] __const__num_outports_at_update_recv_required_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_send_required_vector = 4'd12;
	reg [0:0] all_send_accepted;
	reg [1:0] in_dir [0:11];
	reg [0:0] in_dir_local [0:11];
	reg [11:0] prologue_allowing_vector;
	wire [2:0] prologue_count_wire [0:15][0:1];
	reg [2:0] prologue_counter [0:15][0:1];
	reg [2:0] prologue_counter_next [0:15][0:1];
	wire [18:0] recv_data_msg [0:1];
	wire [0:0] recv_data_val [0:1];
	reg [1:0] recv_required_vector;
	reg [11:0] recv_valid_or_prologue_allowing_vector;
	reg [11:0] recv_valid_vector;
	reg [11:0] send_accepted;
	reg [11:0] send_accepted_next;
	reg [11:0] send_rdy_vector;
	reg [11:0] send_required_vector;
	function automatic [3:0] sv2v_cast_4;
		input reg [3:0] inp;
		sv2v_cast_4 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : update_in_dir_vector
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_in_dir_vector; i = i + 1'd1)
				begin
					in_dir[sv2v_cast_4(i)] = 2'd0;
					in_dir_local[sv2v_cast_4(i)] = 1'd0;
				end
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_in_dir_vector; i = i + 1'd1)
				begin
					in_dir[sv2v_cast_4(i)] = crossbar_outport[(11 - sv2v_cast_4(i)) * 2+:2];
					if (in_dir[sv2v_cast_4(i)] > 2'd0)
						in_dir_local[sv2v_cast_4(i)] = sv2v_cast_1(in_dir[sv2v_cast_4(i)] - 2'd1);
				end
		end
	end
	always @(*) begin : update_prologue_allowing_vector
		if (_sv2v_0)
			;
		prologue_allowing_vector = 12'd0;
		begin : sv2v_autoblock_3
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_prologue_allowing_vector; i = i + 1'd1)
				if (in_dir[sv2v_cast_4(i)] > 2'd0)
					prologue_allowing_vector[sv2v_cast_4(i)] = prologue_counter[ctrl_addr_inport][in_dir_local[sv2v_cast_4(i)]] < prologue_count_wire[ctrl_addr_inport][in_dir_local[sv2v_cast_4(i)]];
				else
					prologue_allowing_vector[sv2v_cast_4(i)] = 1'd1;
		end
	end
	always @(*) begin : update_prologue_counter_next
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_4
			reg [31:0] addr;
			for (addr = 1'd0; addr < __const__ctrl_mem_size_at_update_prologue_counter_next; addr = addr + 1'd1)
				begin : sv2v_autoblock_5
					reg [31:0] i;
					for (i = 1'd0; i < __const__num_inports_at_update_prologue_counter_next; i = i + 1'd1)
						begin
							prologue_counter_next[sv2v_cast_4(addr)][sv2v_cast_1(i)] = prologue_counter[sv2v_cast_4(addr)][sv2v_cast_1(i)];
							begin : sv2v_autoblock_6
								reg [31:0] j;
								for (j = 1'd0; j < __const__num_outports_at_update_prologue_counter_next; j = j + 1'd1)
									if ((((recv_opt__rdy & (in_dir[sv2v_cast_4(j)] > 2'd0)) & (in_dir_local[sv2v_cast_4(j)] == sv2v_cast_1(i))) & (sv2v_cast_4(addr) == ctrl_addr_inport)) & (prologue_counter[sv2v_cast_4(addr)][sv2v_cast_1(i)] < prologue_count_wire[sv2v_cast_4(addr)][sv2v_cast_1(i)]))
										prologue_counter_next[sv2v_cast_4(addr)][sv2v_cast_1(i)] = prologue_counter[sv2v_cast_4(addr)][sv2v_cast_1(i)] + 3'd1;
							end
						end
				end
		end
	end
	always @(*) begin : update_prologue_or_valid_vector
		if (_sv2v_0)
			;
		recv_valid_or_prologue_allowing_vector = 12'd0;
		begin : sv2v_autoblock_7
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_prologue_or_valid_vector; i = i + 1'd1)
				recv_valid_or_prologue_allowing_vector[sv2v_cast_4(i)] = recv_valid_vector[sv2v_cast_4(i)] | prologue_allowing_vector[sv2v_cast_4(i)];
		end
	end
	always @(*) begin : update_rdy_vector
		if (_sv2v_0)
			;
		send_rdy_vector = 12'd0;
		begin : sv2v_autoblock_8
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_rdy_vector; i = i + 1'd1)
				if ((in_dir[sv2v_cast_4(i)] > 2'd0) & (~compute_done | (sv2v_cast_4(i) < __const__outport_towards_local_base_id_at_update_rdy_vector)))
					send_rdy_vector[sv2v_cast_4(i)] = send_data__rdy[11 - sv2v_cast_4(i)+:1];
				else
					send_rdy_vector[sv2v_cast_4(i)] = 1'd1;
		end
	end
	always @(*) begin : update_recv_required_vector
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_9
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_update_recv_required_vector; i = i + 1'd1)
				recv_required_vector[sv2v_cast_1(i)] = 1'd0;
		end
		begin : sv2v_autoblock_10
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_recv_required_vector; i = i + 1'd1)
				if (in_dir[sv2v_cast_4(i)] > 2'd0)
					recv_required_vector[in_dir_local[sv2v_cast_4(i)]] = 1'd1;
		end
	end
	always @(*) begin : update_send_accepted_next
		if (_sv2v_0)
			;
		send_accepted_next = send_accepted;
		if (recv_opt__val & (recv_opt__msg[142-:7] != __const__OPT_START)) begin
			begin : sv2v_autoblock_11
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_outports_at_update_send_accepted_next; i = i + 1'd1)
					if (((send_required_vector[sv2v_cast_4(i)] & ~send_accepted[sv2v_cast_4(i)]) & send_data__rdy[11 - sv2v_cast_4(i)+:1]) & send_data__val[11 - sv2v_cast_4(i)+:1])
						send_accepted_next[sv2v_cast_4(i)] = 1'd1;
			end
			if (recv_opt__rdy)
				send_accepted_next = 12'd0;
		end
		else
			send_accepted_next = 12'd0;
	end
	always @(*) begin : update_send_required_vector
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_12
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_send_required_vector; i = i + 1'd1)
				send_required_vector[sv2v_cast_4(i)] = 1'd0;
		end
		begin : sv2v_autoblock_13
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_send_required_vector; i = i + 1'd1)
				if (in_dir[sv2v_cast_4(i)] > 2'd0)
					send_required_vector[sv2v_cast_4(i)] = 1'd1;
		end
	end
	always @(*) begin : update_signal
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_14
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_update_signal; i = i + 1'd1)
				recv_data__rdy[1 - sv2v_cast_1(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_15
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_signal; i = i + 1'd1)
				begin
					send_data__val[11 - sv2v_cast_4(i)+:1] = 1'd0;
					send_data__msg[(11 - sv2v_cast_4(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_opt__rdy = 1'd0;
		all_send_accepted = 1'd0;
		if (recv_opt__val & (recv_opt__msg[142-:7] != __const__OPT_START)) begin
			all_send_accepted = 1'd1;
			begin : sv2v_autoblock_16
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_outports_at_update_signal; i = i + 1'd1)
					if ((send_required_vector[sv2v_cast_4(i)] & ~send_accepted[sv2v_cast_4(i)]) & ~send_rdy_vector[sv2v_cast_4(i)])
						all_send_accepted = 1'd0;
			end
			begin : sv2v_autoblock_17
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_inports_at_update_signal; i = i + 1'd1)
					recv_data__rdy[1 - sv2v_cast_1(i)+:1] = (&recv_valid_vector & all_send_accepted) & recv_required_vector[sv2v_cast_1(i)];
			end
			begin : sv2v_autoblock_18
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_outports_at_update_signal; i = i + 1'd1)
					begin
						send_data__val[11 - sv2v_cast_4(i)+:1] = (&recv_valid_vector & send_required_vector[sv2v_cast_4(i)]) & ~send_accepted[sv2v_cast_4(i)];
						if ((&recv_valid_vector & send_required_vector[sv2v_cast_4(i)]) & ~send_accepted[sv2v_cast_4(i)]) begin
							send_data__msg[((11 - sv2v_cast_4(i)) * 19) + 18-:16] = recv_data_msg[in_dir_local[sv2v_cast_4(i)]][18-:16];
							send_data__msg[((11 - sv2v_cast_4(i)) * 19) + 2] = recv_data_msg[in_dir_local[sv2v_cast_4(i)]][2];
						end
					end
			end
			recv_opt__rdy = all_send_accepted & (&recv_valid_or_prologue_allowing_vector);
		end
	end
	always @(*) begin : update_valid_vector
		if (_sv2v_0)
			;
		recv_valid_vector = 12'd0;
		begin : sv2v_autoblock_19
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_valid_vector; i = i + 1'd1)
				if (in_dir[sv2v_cast_4(i)] > 2'd0)
					recv_valid_vector[sv2v_cast_4(i)] = recv_data_val[in_dir_local[sv2v_cast_4(i)]];
				else
					recv_valid_vector[sv2v_cast_4(i)] = 1'd1;
		end
	end
	always @(posedge clk) begin : update_prologue_counter
		if (reset | clear) begin
			begin : sv2v_autoblock_20
				reg [31:0] addr;
				for (addr = 1'd0; addr < __const__ctrl_mem_size_at_update_prologue_counter; addr = addr + 1'd1)
					begin : sv2v_autoblock_21
						reg [31:0] i;
						for (i = 1'd0; i < __const__num_inports_at_update_prologue_counter; i = i + 1'd1)
							prologue_counter[sv2v_cast_4(addr)][sv2v_cast_1(i)] <= 3'd0;
					end
			end
			send_accepted <= 12'd0;
		end
		else begin
			begin : sv2v_autoblock_22
				reg [31:0] addr;
				for (addr = 1'd0; addr < __const__ctrl_mem_size_at_update_prologue_counter; addr = addr + 1'd1)
					begin : sv2v_autoblock_23
						reg [31:0] i;
						for (i = 1'd0; i < __const__num_inports_at_update_prologue_counter; i = i + 1'd1)
							prologue_counter[sv2v_cast_4(addr)][sv2v_cast_1(i)] <= prologue_counter_next[sv2v_cast_4(addr)][sv2v_cast_1(i)];
					end
			end
			send_accepted <= send_accepted_next;
		end
	end
	assign recv_data_msg[0] = recv_data__msg[19+:19];
	assign recv_data_val[0] = recv_data__val[1+:1];
	assign recv_data_msg[1] = recv_data__msg[0+:19];
	assign recv_data_val[1] = recv_data__val[0+:1];
	assign prologue_count_wire[0][0] = prologue_count_inport[93+:3];
	assign prologue_count_wire[0][1] = prologue_count_inport[90+:3];
	assign prologue_count_wire[1][0] = prologue_count_inport[87+:3];
	assign prologue_count_wire[1][1] = prologue_count_inport[84+:3];
	assign prologue_count_wire[2][0] = prologue_count_inport[81+:3];
	assign prologue_count_wire[2][1] = prologue_count_inport[78+:3];
	assign prologue_count_wire[3][0] = prologue_count_inport[75+:3];
	assign prologue_count_wire[3][1] = prologue_count_inport[72+:3];
	assign prologue_count_wire[4][0] = prologue_count_inport[69+:3];
	assign prologue_count_wire[4][1] = prologue_count_inport[66+:3];
	assign prologue_count_wire[5][0] = prologue_count_inport[63+:3];
	assign prologue_count_wire[5][1] = prologue_count_inport[60+:3];
	assign prologue_count_wire[6][0] = prologue_count_inport[57+:3];
	assign prologue_count_wire[6][1] = prologue_count_inport[54+:3];
	assign prologue_count_wire[7][0] = prologue_count_inport[51+:3];
	assign prologue_count_wire[7][1] = prologue_count_inport[48+:3];
	assign prologue_count_wire[8][0] = prologue_count_inport[45+:3];
	assign prologue_count_wire[8][1] = prologue_count_inport[42+:3];
	assign prologue_count_wire[9][0] = prologue_count_inport[39+:3];
	assign prologue_count_wire[9][1] = prologue_count_inport[36+:3];
	assign prologue_count_wire[10][0] = prologue_count_inport[33+:3];
	assign prologue_count_wire[10][1] = prologue_count_inport[30+:3];
	assign prologue_count_wire[11][0] = prologue_count_inport[27+:3];
	assign prologue_count_wire[11][1] = prologue_count_inport[24+:3];
	assign prologue_count_wire[12][0] = prologue_count_inport[21+:3];
	assign prologue_count_wire[12][1] = prologue_count_inport[18+:3];
	assign prologue_count_wire[13][0] = prologue_count_inport[15+:3];
	assign prologue_count_wire[13][1] = prologue_count_inport[12+:3];
	assign prologue_count_wire[14][0] = prologue_count_inport[9+:3];
	assign prologue_count_wire[14][1] = prologue_count_inport[6+:3];
	assign prologue_count_wire[15][0] = prologue_count_inport[3+:3];
	assign prologue_count_wire[15][1] = prologue_count_inport[0+:3];
	initial _sv2v_0 = 0;
endmodule
module RegisterBankRTL__8d5c207f4f18b76d (
	clk,
	inport_opt,
	inport_valid,
	inport_wdata,
	reset,
	send_data__msg,
	send_data__rdy,
	send_data__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [142:0] inport_opt;
	input wire [2:0] inport_valid;
	input wire [56:0] inport_wdata;
	input wire [0:0] reset;
	output reg [18:0] send_data__msg;
	input wire [0:0] send_data__rdy;
	output reg [0:0] send_data__val;
	localparam [0:0] __const__reg_bank_id_at_access_registers = 1'd0;
	localparam [0:0] __const__reg_bank_id_at_update_send_val = 1'd0;
	wire [0:0] reg_file__clk;
	reg [3:0] reg_file__raddr;
	wire [18:0] reg_file__rdata;
	wire [0:0] reg_file__reset;
	reg [3:0] reg_file__waddr;
	reg [18:0] reg_file__wdata;
	reg [0:0] reg_file__wen;
	RegisterFile__a769b4643274970f reg_file(
		.clk(reg_file__clk),
		.raddr(reg_file__raddr),
		.rdata(reg_file__rdata),
		.reset(reg_file__reset),
		.waddr(reg_file__waddr),
		.wdata(reg_file__wdata),
		.wen(reg_file__wen)
	);
	reg [1:0] __tmpvar__access_registers_read_towards;
	reg [1:0] __tmpvar__access_registers_write_reg_from;
	reg [1:0] __tmpvar__update_send_val_read_towards;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	always @(*) begin : access_registers
		if (_sv2v_0)
			;
		reg_file__raddr[1'd0 * 4+:4] = 4'd0;
		send_data__msg = 19'h00000;
		reg_file__waddr[1'd0 * 4+:4] = 4'd0;
		reg_file__wdata[1'd0 * 19+:19] = 19'h00000;
		reg_file__wen[1'd0+:1] = 1'd0;
		__tmpvar__access_registers_read_towards = inport_opt[16 + (sv2v_cast_2(__const__reg_bank_id_at_access_registers) * 2)+:2];
		if (__tmpvar__access_registers_read_towards > 2'd0) begin
			reg_file__raddr[1'd0 * 4+:4] = inport_opt[0 + (sv2v_cast_2(__const__reg_bank_id_at_access_registers) * 4)+:4];
			send_data__msg = reg_file__rdata[1'd0 * 19+:19];
		end
		__tmpvar__access_registers_write_reg_from = inport_opt[40 + (sv2v_cast_2(__const__reg_bank_id_at_access_registers) * 2)+:2];
		if (~reset & (__tmpvar__access_registers_write_reg_from > 2'd0)) begin
			if (inport_valid[(2 + 2'd1) - __tmpvar__access_registers_write_reg_from+:1]) begin
				reg_file__waddr[1'd0 * 4+:4] = inport_opt[24 + (sv2v_cast_2(__const__reg_bank_id_at_access_registers) * 4)+:4];
				reg_file__wdata[1'd0 * 19+:19] = inport_wdata[((2 + 2'd1) - __tmpvar__access_registers_write_reg_from) * 19+:19];
				reg_file__wen[1'd0+:1] = 1'd1;
			end
		end
	end
	always @(*) begin : update_send_val
		if (_sv2v_0)
			;
		send_data__val = 1'd0;
		__tmpvar__update_send_val_read_towards = inport_opt[16 + (sv2v_cast_2(__const__reg_bank_id_at_update_send_val) * 2)+:2];
		if (~reset & (__tmpvar__update_send_val_read_towards > 2'd0))
			send_data__val = 1'd1;
	end
	assign reg_file__clk = clk;
	assign reg_file__reset = reset;
	initial _sv2v_0 = 0;
endmodule
module RegisterBankRTL__e81d38ec91341cd9 (
	clk,
	inport_opt,
	inport_valid,
	inport_wdata,
	reset,
	send_data__msg,
	send_data__rdy,
	send_data__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [142:0] inport_opt;
	input wire [2:0] inport_valid;
	input wire [56:0] inport_wdata;
	input wire [0:0] reset;
	output reg [18:0] send_data__msg;
	input wire [0:0] send_data__rdy;
	output reg [0:0] send_data__val;
	localparam [0:0] __const__reg_bank_id_at_access_registers = 1'd1;
	localparam [0:0] __const__reg_bank_id_at_update_send_val = 1'd1;
	wire [0:0] reg_file__clk;
	reg [3:0] reg_file__raddr;
	wire [18:0] reg_file__rdata;
	wire [0:0] reg_file__reset;
	reg [3:0] reg_file__waddr;
	reg [18:0] reg_file__wdata;
	reg [0:0] reg_file__wen;
	RegisterFile__a769b4643274970f reg_file(
		.clk(reg_file__clk),
		.raddr(reg_file__raddr),
		.rdata(reg_file__rdata),
		.reset(reg_file__reset),
		.waddr(reg_file__waddr),
		.wdata(reg_file__wdata),
		.wen(reg_file__wen)
	);
	reg [1:0] __tmpvar__access_registers_read_towards;
	reg [1:0] __tmpvar__access_registers_write_reg_from;
	reg [1:0] __tmpvar__update_send_val_read_towards;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	always @(*) begin : access_registers
		if (_sv2v_0)
			;
		reg_file__raddr[1'd0 * 4+:4] = 4'd0;
		send_data__msg = 19'h00000;
		reg_file__waddr[1'd0 * 4+:4] = 4'd0;
		reg_file__wdata[1'd0 * 19+:19] = 19'h00000;
		reg_file__wen[1'd0+:1] = 1'd0;
		__tmpvar__access_registers_read_towards = inport_opt[16 + (sv2v_cast_2(__const__reg_bank_id_at_access_registers) * 2)+:2];
		if (__tmpvar__access_registers_read_towards > 2'd0) begin
			reg_file__raddr[1'd0 * 4+:4] = inport_opt[0 + (sv2v_cast_2(__const__reg_bank_id_at_access_registers) * 4)+:4];
			send_data__msg = reg_file__rdata[1'd0 * 19+:19];
		end
		__tmpvar__access_registers_write_reg_from = inport_opt[40 + (sv2v_cast_2(__const__reg_bank_id_at_access_registers) * 2)+:2];
		if (~reset & (__tmpvar__access_registers_write_reg_from > 2'd0)) begin
			if (inport_valid[(2 + 2'd1) - __tmpvar__access_registers_write_reg_from+:1]) begin
				reg_file__waddr[1'd0 * 4+:4] = inport_opt[24 + (sv2v_cast_2(__const__reg_bank_id_at_access_registers) * 4)+:4];
				reg_file__wdata[1'd0 * 19+:19] = inport_wdata[((2 + 2'd1) - __tmpvar__access_registers_write_reg_from) * 19+:19];
				reg_file__wen[1'd0+:1] = 1'd1;
			end
		end
	end
	always @(*) begin : update_send_val
		if (_sv2v_0)
			;
		send_data__val = 1'd0;
		__tmpvar__update_send_val_read_towards = inport_opt[16 + (sv2v_cast_2(__const__reg_bank_id_at_update_send_val) * 2)+:2];
		if (~reset & (__tmpvar__update_send_val_read_towards > 2'd0))
			send_data__val = 1'd1;
	end
	assign reg_file__clk = clk;
	assign reg_file__reset = reset;
	initial _sv2v_0 = 0;
endmodule
module RegisterBankRTL__5e46f80493c26c16 (
	clk,
	inport_opt,
	inport_valid,
	inport_wdata,
	reset,
	send_data__msg,
	send_data__rdy,
	send_data__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [142:0] inport_opt;
	input wire [2:0] inport_valid;
	input wire [56:0] inport_wdata;
	input wire [0:0] reset;
	output reg [18:0] send_data__msg;
	input wire [0:0] send_data__rdy;
	output reg [0:0] send_data__val;
	localparam [1:0] __const__reg_bank_id_at_access_registers = 2'd2;
	localparam [1:0] __const__reg_bank_id_at_update_send_val = 2'd2;
	wire [0:0] reg_file__clk;
	reg [3:0] reg_file__raddr;
	wire [18:0] reg_file__rdata;
	wire [0:0] reg_file__reset;
	reg [3:0] reg_file__waddr;
	reg [18:0] reg_file__wdata;
	reg [0:0] reg_file__wen;
	RegisterFile__a769b4643274970f reg_file(
		.clk(reg_file__clk),
		.raddr(reg_file__raddr),
		.rdata(reg_file__rdata),
		.reset(reg_file__reset),
		.waddr(reg_file__waddr),
		.wdata(reg_file__wdata),
		.wen(reg_file__wen)
	);
	reg [1:0] __tmpvar__access_registers_read_towards;
	reg [1:0] __tmpvar__access_registers_write_reg_from;
	reg [1:0] __tmpvar__update_send_val_read_towards;
	always @(*) begin : access_registers
		if (_sv2v_0)
			;
		reg_file__raddr[1'd0 * 4+:4] = 4'd0;
		send_data__msg = 19'h00000;
		reg_file__waddr[1'd0 * 4+:4] = 4'd0;
		reg_file__wdata[1'd0 * 19+:19] = 19'h00000;
		reg_file__wen[1'd0+:1] = 1'd0;
		__tmpvar__access_registers_read_towards = inport_opt[16 + (__const__reg_bank_id_at_access_registers * 2)+:2];
		if (__tmpvar__access_registers_read_towards > 2'd0) begin
			reg_file__raddr[1'd0 * 4+:4] = inport_opt[0 + (__const__reg_bank_id_at_access_registers * 4)+:4];
			send_data__msg = reg_file__rdata[1'd0 * 19+:19];
		end
		__tmpvar__access_registers_write_reg_from = inport_opt[40 + (__const__reg_bank_id_at_access_registers * 2)+:2];
		if (~reset & (__tmpvar__access_registers_write_reg_from > 2'd0)) begin
			if (inport_valid[(2 + 2'd1) - __tmpvar__access_registers_write_reg_from+:1]) begin
				reg_file__waddr[1'd0 * 4+:4] = inport_opt[24 + (__const__reg_bank_id_at_access_registers * 4)+:4];
				reg_file__wdata[1'd0 * 19+:19] = inport_wdata[((2 + 2'd1) - __tmpvar__access_registers_write_reg_from) * 19+:19];
				reg_file__wen[1'd0+:1] = 1'd1;
			end
		end
	end
	always @(*) begin : update_send_val
		if (_sv2v_0)
			;
		send_data__val = 1'd0;
		__tmpvar__update_send_val_read_towards = inport_opt[16 + (__const__reg_bank_id_at_update_send_val * 2)+:2];
		if (~reset & (__tmpvar__update_send_val_read_towards > 2'd0))
			send_data__val = 1'd1;
	end
	assign reg_file__clk = clk;
	assign reg_file__reset = reset;
	initial _sv2v_0 = 0;
endmodule
module RegisterBankRTL__448232354cfa0c05 (
	clk,
	inport_opt,
	inport_valid,
	inport_wdata,
	reset,
	send_data__msg,
	send_data__rdy,
	send_data__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [142:0] inport_opt;
	input wire [2:0] inport_valid;
	input wire [56:0] inport_wdata;
	input wire [0:0] reset;
	output reg [18:0] send_data__msg;
	input wire [0:0] send_data__rdy;
	output reg [0:0] send_data__val;
	localparam [1:0] __const__reg_bank_id_at_access_registers = 2'd3;
	localparam [1:0] __const__reg_bank_id_at_update_send_val = 2'd3;
	wire [0:0] reg_file__clk;
	reg [3:0] reg_file__raddr;
	wire [18:0] reg_file__rdata;
	wire [0:0] reg_file__reset;
	reg [3:0] reg_file__waddr;
	reg [18:0] reg_file__wdata;
	reg [0:0] reg_file__wen;
	RegisterFile__a769b4643274970f reg_file(
		.clk(reg_file__clk),
		.raddr(reg_file__raddr),
		.rdata(reg_file__rdata),
		.reset(reg_file__reset),
		.waddr(reg_file__waddr),
		.wdata(reg_file__wdata),
		.wen(reg_file__wen)
	);
	reg [1:0] __tmpvar__access_registers_read_towards;
	reg [1:0] __tmpvar__access_registers_write_reg_from;
	reg [1:0] __tmpvar__update_send_val_read_towards;
	always @(*) begin : access_registers
		if (_sv2v_0)
			;
		reg_file__raddr[1'd0 * 4+:4] = 4'd0;
		send_data__msg = 19'h00000;
		reg_file__waddr[1'd0 * 4+:4] = 4'd0;
		reg_file__wdata[1'd0 * 19+:19] = 19'h00000;
		reg_file__wen[1'd0+:1] = 1'd0;
		__tmpvar__access_registers_read_towards = inport_opt[16 + (__const__reg_bank_id_at_access_registers * 2)+:2];
		if (__tmpvar__access_registers_read_towards > 2'd0) begin
			reg_file__raddr[1'd0 * 4+:4] = inport_opt[0 + (__const__reg_bank_id_at_access_registers * 4)+:4];
			send_data__msg = reg_file__rdata[1'd0 * 19+:19];
		end
		__tmpvar__access_registers_write_reg_from = inport_opt[40 + (__const__reg_bank_id_at_access_registers * 2)+:2];
		if (~reset & (__tmpvar__access_registers_write_reg_from > 2'd0)) begin
			if (inport_valid[(2 + 2'd1) - __tmpvar__access_registers_write_reg_from+:1]) begin
				reg_file__waddr[1'd0 * 4+:4] = inport_opt[24 + (__const__reg_bank_id_at_access_registers * 4)+:4];
				reg_file__wdata[1'd0 * 19+:19] = inport_wdata[((2 + 2'd1) - __tmpvar__access_registers_write_reg_from) * 19+:19];
				reg_file__wen[1'd0+:1] = 1'd1;
			end
		end
	end
	always @(*) begin : update_send_val
		if (_sv2v_0)
			;
		send_data__val = 1'd0;
		__tmpvar__update_send_val_read_towards = inport_opt[16 + (__const__reg_bank_id_at_update_send_val * 2)+:2];
		if (~reset & (__tmpvar__update_send_val_read_towards > 2'd0))
			send_data__val = 1'd1;
	end
	assign reg_file__clk = clk;
	assign reg_file__reset = reset;
	initial _sv2v_0 = 0;
endmodule
module RegisterClusterRTL__8e4daa051299f03b (
	clk,
	inport_opt,
	reset,
	recv_data_from_const__msg,
	recv_data_from_const__rdy,
	recv_data_from_const__val,
	recv_data_from_fu_crossbar__msg,
	recv_data_from_fu_crossbar__rdy,
	recv_data_from_fu_crossbar__val,
	recv_data_from_routing_crossbar__msg,
	recv_data_from_routing_crossbar__rdy,
	recv_data_from_routing_crossbar__val,
	send_data_to_fu__msg,
	send_data_to_fu__rdy,
	send_data_to_fu__val,
	send_data_to_routing_crossbar__msg,
	send_data_to_routing_crossbar__rdy,
	send_data_to_routing_crossbar__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [142:0] inport_opt;
	input wire [0:0] reset;
	input wire [75:0] recv_data_from_const__msg;
	output reg [3:0] recv_data_from_const__rdy;
	input wire [3:0] recv_data_from_const__val;
	input wire [75:0] recv_data_from_fu_crossbar__msg;
	output reg [3:0] recv_data_from_fu_crossbar__rdy;
	input wire [3:0] recv_data_from_fu_crossbar__val;
	input wire [75:0] recv_data_from_routing_crossbar__msg;
	output reg [3:0] recv_data_from_routing_crossbar__rdy;
	input wire [3:0] recv_data_from_routing_crossbar__val;
	output reg [75:0] send_data_to_fu__msg;
	input wire [3:0] send_data_to_fu__rdy;
	output reg [3:0] send_data_to_fu__val;
	output reg [75:0] send_data_to_routing_crossbar__msg;
	input wire [3:0] send_data_to_routing_crossbar__rdy;
	output reg [3:0] send_data_to_routing_crossbar__val;
	localparam [2:0] __const__num_reg_banks_at_update_msgs_signals = 3'd4;
	localparam [0:0] __const__kReadTowardsFu = 1'd1;
	localparam [1:0] __const__kReadTowardsBoth = 2'd3;
	localparam [1:0] __const__kReadTowardsRoutingXbar = 2'd2;
	wire [0:0] reg_bank__clk [0:3];
	wire [142:0] reg_bank__inport_opt [0:3];
	wire [2:0] reg_bank__inport_valid [0:3];
	wire [56:0] reg_bank__inport_wdata [0:3];
	wire [0:0] reg_bank__reset [0:3];
	wire [18:0] reg_bank__send_data__msg [0:3];
	reg [0:0] reg_bank__send_data__rdy [0:3];
	wire [0:0] reg_bank__send_data__val [0:3];
	RegisterBankRTL__8d5c207f4f18b76d reg_bank__0(
		.clk(reg_bank__clk[0]),
		.inport_opt(reg_bank__inport_opt[0]),
		.inport_valid(reg_bank__inport_valid[0]),
		.inport_wdata(reg_bank__inport_wdata[0]),
		.reset(reg_bank__reset[0]),
		.send_data__msg(reg_bank__send_data__msg[0]),
		.send_data__rdy(reg_bank__send_data__rdy[0]),
		.send_data__val(reg_bank__send_data__val[0])
	);
	RegisterBankRTL__e81d38ec91341cd9 reg_bank__1(
		.clk(reg_bank__clk[1]),
		.inport_opt(reg_bank__inport_opt[1]),
		.inport_valid(reg_bank__inport_valid[1]),
		.inport_wdata(reg_bank__inport_wdata[1]),
		.reset(reg_bank__reset[1]),
		.send_data__msg(reg_bank__send_data__msg[1]),
		.send_data__rdy(reg_bank__send_data__rdy[1]),
		.send_data__val(reg_bank__send_data__val[1])
	);
	RegisterBankRTL__5e46f80493c26c16 reg_bank__2(
		.clk(reg_bank__clk[2]),
		.inport_opt(reg_bank__inport_opt[2]),
		.inport_valid(reg_bank__inport_valid[2]),
		.inport_wdata(reg_bank__inport_wdata[2]),
		.reset(reg_bank__reset[2]),
		.send_data__msg(reg_bank__send_data__msg[2]),
		.send_data__rdy(reg_bank__send_data__rdy[2]),
		.send_data__val(reg_bank__send_data__val[2])
	);
	RegisterBankRTL__448232354cfa0c05 reg_bank__3(
		.clk(reg_bank__clk[3]),
		.inport_opt(reg_bank__inport_opt[3]),
		.inport_valid(reg_bank__inport_valid[3]),
		.inport_wdata(reg_bank__inport_wdata[3]),
		.reset(reg_bank__reset[3]),
		.send_data__msg(reg_bank__send_data__msg[3]),
		.send_data__rdy(reg_bank__send_data__rdy[3]),
		.send_data__val(reg_bank__send_data__val[3])
	);
	reg [1:0] __tmpvar__update_msgs_signals_read_towards;
	reg [0:0] __tmpvar__update_msgs_signals_reg_towards_fu;
	reg [0:0] __tmpvar__update_msgs_signals_reg_towards_routing_xbar;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	always @(*) begin : update_msgs_signals
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_reg_banks_at_update_msgs_signals; i = i + 1'd1)
				begin
					send_data_to_fu__msg[(3 - sv2v_cast_2(i)) * 19+:19] = 19'h00000;
					recv_data_from_routing_crossbar__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
					recv_data_from_fu_crossbar__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
					recv_data_from_const__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
					send_data_to_fu__val[3 - sv2v_cast_2(i)+:1] = 1'd0;
					send_data_to_routing_crossbar__msg[(3 - sv2v_cast_2(i)) * 19+:19] = 19'h00000;
					send_data_to_routing_crossbar__val[3 - sv2v_cast_2(i)+:1] = 1'd0;
				end
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_reg_banks_at_update_msgs_signals; i = i + 1'd1)
				begin
					__tmpvar__update_msgs_signals_read_towards = inport_opt[16 + (sv2v_cast_2(i) * 2)+:2];
					__tmpvar__update_msgs_signals_reg_towards_fu = (__tmpvar__update_msgs_signals_read_towards == sv2v_cast_2(__const__kReadTowardsFu)) | (__tmpvar__update_msgs_signals_read_towards == __const__kReadTowardsBoth);
					__tmpvar__update_msgs_signals_reg_towards_routing_xbar = (__tmpvar__update_msgs_signals_read_towards == __const__kReadTowardsRoutingXbar) | (__tmpvar__update_msgs_signals_read_towards == __const__kReadTowardsBoth);
					if (reg_bank__send_data__val[sv2v_cast_2(i)] & __tmpvar__update_msgs_signals_reg_towards_fu)
						send_data_to_fu__msg[(3 - sv2v_cast_2(i)) * 19+:19] = reg_bank__send_data__msg[sv2v_cast_2(i)];
					else if (recv_data_from_routing_crossbar__val[3 - sv2v_cast_2(i)+:1])
						send_data_to_fu__msg[(3 - sv2v_cast_2(i)) * 19+:19] = recv_data_from_routing_crossbar__msg[(3 - sv2v_cast_2(i)) * 19+:19];
					send_data_to_fu__val[3 - sv2v_cast_2(i)+:1] = recv_data_from_routing_crossbar__val[3 - sv2v_cast_2(i)+:1] | (reg_bank__send_data__val[sv2v_cast_2(i)] & __tmpvar__update_msgs_signals_reg_towards_fu);
					reg_bank__send_data__rdy[sv2v_cast_2(i)] = send_data_to_fu__rdy[3 - sv2v_cast_2(i)+:1];
					recv_data_from_routing_crossbar__rdy[3 - sv2v_cast_2(i)+:1] = send_data_to_fu__rdy[3 - sv2v_cast_2(i)+:1];
					recv_data_from_fu_crossbar__rdy[3 - sv2v_cast_2(i)+:1] = 1'd1;
					recv_data_from_const__rdy[3 - sv2v_cast_2(i)+:1] = 1'd1;
					if (__tmpvar__update_msgs_signals_reg_towards_routing_xbar) begin
						send_data_to_routing_crossbar__msg[(3 - sv2v_cast_2(i)) * 19+:19] = reg_bank__send_data__msg[sv2v_cast_2(i)];
						send_data_to_routing_crossbar__val[3 - sv2v_cast_2(i)+:1] = 1'd1;
					end
				end
		end
	end
	assign reg_bank__clk[0] = clk;
	assign reg_bank__reset[0] = reset;
	assign reg_bank__clk[1] = clk;
	assign reg_bank__reset[1] = reset;
	assign reg_bank__clk[2] = clk;
	assign reg_bank__reset[2] = reset;
	assign reg_bank__clk[3] = clk;
	assign reg_bank__reset[3] = reset;
	assign reg_bank__inport_opt[0] = inport_opt;
	assign reg_bank__inport_wdata[0][38+:19] = recv_data_from_routing_crossbar__msg[57+:19];
	assign reg_bank__inport_wdata[0][19+:19] = recv_data_from_fu_crossbar__msg[57+:19];
	assign reg_bank__inport_wdata[0][0+:19] = recv_data_from_const__msg[57+:19];
	assign reg_bank__inport_valid[0][2+:1] = recv_data_from_routing_crossbar__val[3+:1];
	assign reg_bank__inport_valid[0][1+:1] = recv_data_from_fu_crossbar__val[3+:1];
	assign reg_bank__inport_valid[0][0+:1] = recv_data_from_const__val[3+:1];
	assign reg_bank__inport_opt[1] = inport_opt;
	assign reg_bank__inport_wdata[1][38+:19] = recv_data_from_routing_crossbar__msg[38+:19];
	assign reg_bank__inport_wdata[1][19+:19] = recv_data_from_fu_crossbar__msg[38+:19];
	assign reg_bank__inport_wdata[1][0+:19] = recv_data_from_const__msg[38+:19];
	assign reg_bank__inport_valid[1][2+:1] = recv_data_from_routing_crossbar__val[2+:1];
	assign reg_bank__inport_valid[1][1+:1] = recv_data_from_fu_crossbar__val[2+:1];
	assign reg_bank__inport_valid[1][0+:1] = recv_data_from_const__val[2+:1];
	assign reg_bank__inport_opt[2] = inport_opt;
	assign reg_bank__inport_wdata[2][38+:19] = recv_data_from_routing_crossbar__msg[19+:19];
	assign reg_bank__inport_wdata[2][19+:19] = recv_data_from_fu_crossbar__msg[19+:19];
	assign reg_bank__inport_wdata[2][0+:19] = recv_data_from_const__msg[19+:19];
	assign reg_bank__inport_valid[2][2+:1] = recv_data_from_routing_crossbar__val[1+:1];
	assign reg_bank__inport_valid[2][1+:1] = recv_data_from_fu_crossbar__val[1+:1];
	assign reg_bank__inport_valid[2][0+:1] = recv_data_from_const__val[1+:1];
	assign reg_bank__inport_opt[3] = inport_opt;
	assign reg_bank__inport_wdata[3][38+:19] = recv_data_from_routing_crossbar__msg[0+:19];
	assign reg_bank__inport_wdata[3][19+:19] = recv_data_from_fu_crossbar__msg[0+:19];
	assign reg_bank__inport_wdata[3][0+:19] = recv_data_from_const__msg[0+:19];
	assign reg_bank__inport_valid[3][2+:1] = recv_data_from_routing_crossbar__val[0+:1];
	assign reg_bank__inport_valid[3][1+:1] = recv_data_from_fu_crossbar__val[0+:1];
	assign reg_bank__inport_valid[3][0+:1] = recv_data_from_const__val[0+:1];
	initial _sv2v_0 = 0;
endmodule
module CrossbarRTL__e0c19995a0db79d1 (
	cgra_id,
	clear,
	clk,
	compute_done,
	crossbar_id,
	crossbar_outport,
	ctrl_addr_inport,
	prologue_count_inport,
	reset,
	tile_id,
	recv_data__msg,
	recv_data__rdy,
	recv_data__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_data__msg,
	send_data__rdy,
	send_data__val
);
	reg _sv2v_0;
	input wire [0:0] cgra_id;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [0:0] compute_done;
	input wire [0:0] crossbar_id;
	input wire [47:0] crossbar_outport;
	input wire [3:0] ctrl_addr_inport;
	input wire [575:0] prologue_count_inport;
	input wire [0:0] reset;
	input wire [4:0] tile_id;
	input wire [227:0] recv_data__msg;
	output reg [11:0] recv_data__rdy;
	input wire [11:0] recv_data__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [227:0] send_data__msg;
	input wire [11:0] send_data__rdy;
	output reg [11:0] send_data__val;
	localparam [3:0] __const__num_inports_at_update_signal = 4'd12;
	localparam [3:0] __const__num_outports_at_update_signal = 4'd12;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [4:0] __const__ctrl_mem_size_at_update_prologue_counter = 5'd16;
	localparam [3:0] __const__num_inports_at_update_prologue_counter = 4'd12;
	localparam [4:0] __const__ctrl_mem_size_at_update_prologue_counter_next = 5'd16;
	localparam [3:0] __const__num_inports_at_update_prologue_counter_next = 4'd12;
	localparam [3:0] __const__num_outports_at_update_prologue_counter_next = 4'd12;
	localparam [3:0] __const__num_outports_at_update_send_accepted_next = 4'd12;
	localparam [3:0] __const__num_outports_at_update_prologue_allowing_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_prologue_or_valid_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_in_dir_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_rdy_vector = 4'd12;
	localparam [3:0] __const__outport_towards_local_base_id_at_update_rdy_vector = 4'd8;
	localparam [3:0] __const__num_outports_at_update_valid_vector = 4'd12;
	localparam [3:0] __const__num_inports_at_update_recv_required_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_recv_required_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_send_required_vector = 4'd12;
	reg [0:0] all_send_accepted;
	reg [3:0] in_dir [0:11];
	reg [3:0] in_dir_local [0:11];
	reg [11:0] prologue_allowing_vector;
	wire [2:0] prologue_count_wire [0:15][0:11];
	reg [2:0] prologue_counter [0:15][0:11];
	reg [2:0] prologue_counter_next [0:15][0:11];
	wire [18:0] recv_data_msg [0:11];
	wire [0:0] recv_data_val [0:11];
	reg [11:0] recv_required_vector;
	reg [11:0] recv_valid_or_prologue_allowing_vector;
	reg [11:0] recv_valid_vector;
	reg [11:0] send_accepted;
	reg [11:0] send_accepted_next;
	reg [11:0] send_rdy_vector;
	reg [11:0] send_required_vector;
	function automatic [3:0] sv2v_cast_4;
		input reg [3:0] inp;
		sv2v_cast_4 = inp;
	endfunction
	always @(*) begin : update_in_dir_vector
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_in_dir_vector; i = i + 1'd1)
				begin
					in_dir[sv2v_cast_4(i)] = 4'd0;
					in_dir_local[sv2v_cast_4(i)] = 4'd0;
				end
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_in_dir_vector; i = i + 1'd1)
				begin
					in_dir[sv2v_cast_4(i)] = crossbar_outport[(11 - sv2v_cast_4(i)) * 4+:4];
					if (in_dir[sv2v_cast_4(i)] > 4'd0)
						in_dir_local[sv2v_cast_4(i)] = in_dir[sv2v_cast_4(i)] - 4'd1;
				end
		end
	end
	always @(*) begin : update_prologue_allowing_vector
		if (_sv2v_0)
			;
		prologue_allowing_vector = 12'd0;
		begin : sv2v_autoblock_3
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_prologue_allowing_vector; i = i + 1'd1)
				if (in_dir[sv2v_cast_4(i)] > 4'd0)
					prologue_allowing_vector[sv2v_cast_4(i)] = prologue_counter[ctrl_addr_inport][in_dir_local[sv2v_cast_4(i)]] < prologue_count_wire[ctrl_addr_inport][in_dir_local[sv2v_cast_4(i)]];
				else
					prologue_allowing_vector[sv2v_cast_4(i)] = 1'd1;
		end
	end
	always @(*) begin : update_prologue_counter_next
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_4
			reg [31:0] addr;
			for (addr = 1'd0; addr < __const__ctrl_mem_size_at_update_prologue_counter_next; addr = addr + 1'd1)
				begin : sv2v_autoblock_5
					reg [31:0] i;
					for (i = 1'd0; i < __const__num_inports_at_update_prologue_counter_next; i = i + 1'd1)
						begin
							prologue_counter_next[sv2v_cast_4(addr)][sv2v_cast_4(i)] = prologue_counter[sv2v_cast_4(addr)][sv2v_cast_4(i)];
							begin : sv2v_autoblock_6
								reg [31:0] j;
								for (j = 1'd0; j < __const__num_outports_at_update_prologue_counter_next; j = j + 1'd1)
									if ((((recv_opt__rdy & (in_dir[sv2v_cast_4(j)] > 4'd0)) & (in_dir_local[sv2v_cast_4(j)] == sv2v_cast_4(i))) & (sv2v_cast_4(addr) == ctrl_addr_inport)) & (prologue_counter[sv2v_cast_4(addr)][sv2v_cast_4(i)] < prologue_count_wire[sv2v_cast_4(addr)][sv2v_cast_4(i)]))
										prologue_counter_next[sv2v_cast_4(addr)][sv2v_cast_4(i)] = prologue_counter[sv2v_cast_4(addr)][sv2v_cast_4(i)] + 3'd1;
							end
						end
				end
		end
	end
	always @(*) begin : update_prologue_or_valid_vector
		if (_sv2v_0)
			;
		recv_valid_or_prologue_allowing_vector = 12'd0;
		begin : sv2v_autoblock_7
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_prologue_or_valid_vector; i = i + 1'd1)
				recv_valid_or_prologue_allowing_vector[sv2v_cast_4(i)] = recv_valid_vector[sv2v_cast_4(i)] | prologue_allowing_vector[sv2v_cast_4(i)];
		end
	end
	always @(*) begin : update_rdy_vector
		if (_sv2v_0)
			;
		send_rdy_vector = 12'd0;
		begin : sv2v_autoblock_8
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_rdy_vector; i = i + 1'd1)
				if ((in_dir[sv2v_cast_4(i)] > 4'd0) & (~compute_done | (sv2v_cast_4(i) < __const__outport_towards_local_base_id_at_update_rdy_vector)))
					send_rdy_vector[sv2v_cast_4(i)] = send_data__rdy[11 - sv2v_cast_4(i)+:1];
				else
					send_rdy_vector[sv2v_cast_4(i)] = 1'd1;
		end
	end
	always @(*) begin : update_recv_required_vector
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_9
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_update_recv_required_vector; i = i + 1'd1)
				recv_required_vector[sv2v_cast_4(i)] = 1'd0;
		end
		begin : sv2v_autoblock_10
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_recv_required_vector; i = i + 1'd1)
				if (in_dir[sv2v_cast_4(i)] > 4'd0)
					recv_required_vector[in_dir_local[sv2v_cast_4(i)]] = 1'd1;
		end
	end
	always @(*) begin : update_send_accepted_next
		if (_sv2v_0)
			;
		send_accepted_next = send_accepted;
		if (recv_opt__val & (recv_opt__msg[142-:7] != __const__OPT_START)) begin
			begin : sv2v_autoblock_11
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_outports_at_update_send_accepted_next; i = i + 1'd1)
					if (((send_required_vector[sv2v_cast_4(i)] & ~send_accepted[sv2v_cast_4(i)]) & send_data__rdy[11 - sv2v_cast_4(i)+:1]) & send_data__val[11 - sv2v_cast_4(i)+:1])
						send_accepted_next[sv2v_cast_4(i)] = 1'd1;
			end
			if (recv_opt__rdy)
				send_accepted_next = 12'd0;
		end
		else
			send_accepted_next = 12'd0;
	end
	always @(*) begin : update_send_required_vector
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_12
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_send_required_vector; i = i + 1'd1)
				send_required_vector[sv2v_cast_4(i)] = 1'd0;
		end
		begin : sv2v_autoblock_13
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_send_required_vector; i = i + 1'd1)
				if (in_dir[sv2v_cast_4(i)] > 4'd0)
					send_required_vector[sv2v_cast_4(i)] = 1'd1;
		end
	end
	always @(*) begin : update_signal
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_14
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_update_signal; i = i + 1'd1)
				recv_data__rdy[11 - sv2v_cast_4(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_15
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_signal; i = i + 1'd1)
				begin
					send_data__val[11 - sv2v_cast_4(i)+:1] = 1'd0;
					send_data__msg[(11 - sv2v_cast_4(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_opt__rdy = 1'd0;
		all_send_accepted = 1'd0;
		if (recv_opt__val & (recv_opt__msg[142-:7] != __const__OPT_START)) begin
			all_send_accepted = 1'd1;
			begin : sv2v_autoblock_16
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_outports_at_update_signal; i = i + 1'd1)
					if ((send_required_vector[sv2v_cast_4(i)] & ~send_accepted[sv2v_cast_4(i)]) & ~send_rdy_vector[sv2v_cast_4(i)])
						all_send_accepted = 1'd0;
			end
			begin : sv2v_autoblock_17
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_inports_at_update_signal; i = i + 1'd1)
					recv_data__rdy[11 - sv2v_cast_4(i)+:1] = (&recv_valid_vector & all_send_accepted) & recv_required_vector[sv2v_cast_4(i)];
			end
			begin : sv2v_autoblock_18
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_outports_at_update_signal; i = i + 1'd1)
					begin
						send_data__val[11 - sv2v_cast_4(i)+:1] = (&recv_valid_vector & send_required_vector[sv2v_cast_4(i)]) & ~send_accepted[sv2v_cast_4(i)];
						if ((&recv_valid_vector & send_required_vector[sv2v_cast_4(i)]) & ~send_accepted[sv2v_cast_4(i)]) begin
							send_data__msg[((11 - sv2v_cast_4(i)) * 19) + 18-:16] = recv_data_msg[in_dir_local[sv2v_cast_4(i)]][18-:16];
							send_data__msg[((11 - sv2v_cast_4(i)) * 19) + 2] = recv_data_msg[in_dir_local[sv2v_cast_4(i)]][2];
						end
					end
			end
			recv_opt__rdy = all_send_accepted & (&recv_valid_or_prologue_allowing_vector);
		end
	end
	always @(*) begin : update_valid_vector
		if (_sv2v_0)
			;
		recv_valid_vector = 12'd0;
		begin : sv2v_autoblock_19
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_valid_vector; i = i + 1'd1)
				if (in_dir[sv2v_cast_4(i)] > 4'd0)
					recv_valid_vector[sv2v_cast_4(i)] = recv_data_val[in_dir_local[sv2v_cast_4(i)]];
				else
					recv_valid_vector[sv2v_cast_4(i)] = 1'd1;
		end
	end
	always @(posedge clk) begin : update_prologue_counter
		if (reset | clear) begin
			begin : sv2v_autoblock_20
				reg [31:0] addr;
				for (addr = 1'd0; addr < __const__ctrl_mem_size_at_update_prologue_counter; addr = addr + 1'd1)
					begin : sv2v_autoblock_21
						reg [31:0] i;
						for (i = 1'd0; i < __const__num_inports_at_update_prologue_counter; i = i + 1'd1)
							prologue_counter[sv2v_cast_4(addr)][sv2v_cast_4(i)] <= 3'd0;
					end
			end
			send_accepted <= 12'd0;
		end
		else begin
			begin : sv2v_autoblock_22
				reg [31:0] addr;
				for (addr = 1'd0; addr < __const__ctrl_mem_size_at_update_prologue_counter; addr = addr + 1'd1)
					begin : sv2v_autoblock_23
						reg [31:0] i;
						for (i = 1'd0; i < __const__num_inports_at_update_prologue_counter; i = i + 1'd1)
							prologue_counter[sv2v_cast_4(addr)][sv2v_cast_4(i)] <= prologue_counter_next[sv2v_cast_4(addr)][sv2v_cast_4(i)];
					end
			end
			send_accepted <= send_accepted_next;
		end
	end
	assign recv_data_msg[0] = recv_data__msg[209+:19];
	assign recv_data_val[0] = recv_data__val[11+:1];
	assign recv_data_msg[1] = recv_data__msg[190+:19];
	assign recv_data_val[1] = recv_data__val[10+:1];
	assign recv_data_msg[2] = recv_data__msg[171+:19];
	assign recv_data_val[2] = recv_data__val[9+:1];
	assign recv_data_msg[3] = recv_data__msg[152+:19];
	assign recv_data_val[3] = recv_data__val[8+:1];
	assign recv_data_msg[4] = recv_data__msg[133+:19];
	assign recv_data_val[4] = recv_data__val[7+:1];
	assign recv_data_msg[5] = recv_data__msg[114+:19];
	assign recv_data_val[5] = recv_data__val[6+:1];
	assign recv_data_msg[6] = recv_data__msg[95+:19];
	assign recv_data_val[6] = recv_data__val[5+:1];
	assign recv_data_msg[7] = recv_data__msg[76+:19];
	assign recv_data_val[7] = recv_data__val[4+:1];
	assign recv_data_msg[8] = recv_data__msg[57+:19];
	assign recv_data_val[8] = recv_data__val[3+:1];
	assign recv_data_msg[9] = recv_data__msg[38+:19];
	assign recv_data_val[9] = recv_data__val[2+:1];
	assign recv_data_msg[10] = recv_data__msg[19+:19];
	assign recv_data_val[10] = recv_data__val[1+:1];
	assign recv_data_msg[11] = recv_data__msg[0+:19];
	assign recv_data_val[11] = recv_data__val[0+:1];
	assign prologue_count_wire[0][0] = prologue_count_inport[573+:3];
	assign prologue_count_wire[0][1] = prologue_count_inport[570+:3];
	assign prologue_count_wire[0][2] = prologue_count_inport[567+:3];
	assign prologue_count_wire[0][3] = prologue_count_inport[564+:3];
	assign prologue_count_wire[0][4] = prologue_count_inport[561+:3];
	assign prologue_count_wire[0][5] = prologue_count_inport[558+:3];
	assign prologue_count_wire[0][6] = prologue_count_inport[555+:3];
	assign prologue_count_wire[0][7] = prologue_count_inport[552+:3];
	assign prologue_count_wire[0][8] = prologue_count_inport[549+:3];
	assign prologue_count_wire[0][9] = prologue_count_inport[546+:3];
	assign prologue_count_wire[0][10] = prologue_count_inport[543+:3];
	assign prologue_count_wire[0][11] = prologue_count_inport[540+:3];
	assign prologue_count_wire[1][0] = prologue_count_inport[537+:3];
	assign prologue_count_wire[1][1] = prologue_count_inport[534+:3];
	assign prologue_count_wire[1][2] = prologue_count_inport[531+:3];
	assign prologue_count_wire[1][3] = prologue_count_inport[528+:3];
	assign prologue_count_wire[1][4] = prologue_count_inport[525+:3];
	assign prologue_count_wire[1][5] = prologue_count_inport[522+:3];
	assign prologue_count_wire[1][6] = prologue_count_inport[519+:3];
	assign prologue_count_wire[1][7] = prologue_count_inport[516+:3];
	assign prologue_count_wire[1][8] = prologue_count_inport[513+:3];
	assign prologue_count_wire[1][9] = prologue_count_inport[510+:3];
	assign prologue_count_wire[1][10] = prologue_count_inport[507+:3];
	assign prologue_count_wire[1][11] = prologue_count_inport[504+:3];
	assign prologue_count_wire[2][0] = prologue_count_inport[501+:3];
	assign prologue_count_wire[2][1] = prologue_count_inport[498+:3];
	assign prologue_count_wire[2][2] = prologue_count_inport[495+:3];
	assign prologue_count_wire[2][3] = prologue_count_inport[492+:3];
	assign prologue_count_wire[2][4] = prologue_count_inport[489+:3];
	assign prologue_count_wire[2][5] = prologue_count_inport[486+:3];
	assign prologue_count_wire[2][6] = prologue_count_inport[483+:3];
	assign prologue_count_wire[2][7] = prologue_count_inport[480+:3];
	assign prologue_count_wire[2][8] = prologue_count_inport[477+:3];
	assign prologue_count_wire[2][9] = prologue_count_inport[474+:3];
	assign prologue_count_wire[2][10] = prologue_count_inport[471+:3];
	assign prologue_count_wire[2][11] = prologue_count_inport[468+:3];
	assign prologue_count_wire[3][0] = prologue_count_inport[465+:3];
	assign prologue_count_wire[3][1] = prologue_count_inport[462+:3];
	assign prologue_count_wire[3][2] = prologue_count_inport[459+:3];
	assign prologue_count_wire[3][3] = prologue_count_inport[456+:3];
	assign prologue_count_wire[3][4] = prologue_count_inport[453+:3];
	assign prologue_count_wire[3][5] = prologue_count_inport[450+:3];
	assign prologue_count_wire[3][6] = prologue_count_inport[447+:3];
	assign prologue_count_wire[3][7] = prologue_count_inport[444+:3];
	assign prologue_count_wire[3][8] = prologue_count_inport[441+:3];
	assign prologue_count_wire[3][9] = prologue_count_inport[438+:3];
	assign prologue_count_wire[3][10] = prologue_count_inport[435+:3];
	assign prologue_count_wire[3][11] = prologue_count_inport[432+:3];
	assign prologue_count_wire[4][0] = prologue_count_inport[429+:3];
	assign prologue_count_wire[4][1] = prologue_count_inport[426+:3];
	assign prologue_count_wire[4][2] = prologue_count_inport[423+:3];
	assign prologue_count_wire[4][3] = prologue_count_inport[420+:3];
	assign prologue_count_wire[4][4] = prologue_count_inport[417+:3];
	assign prologue_count_wire[4][5] = prologue_count_inport[414+:3];
	assign prologue_count_wire[4][6] = prologue_count_inport[411+:3];
	assign prologue_count_wire[4][7] = prologue_count_inport[408+:3];
	assign prologue_count_wire[4][8] = prologue_count_inport[405+:3];
	assign prologue_count_wire[4][9] = prologue_count_inport[402+:3];
	assign prologue_count_wire[4][10] = prologue_count_inport[399+:3];
	assign prologue_count_wire[4][11] = prologue_count_inport[396+:3];
	assign prologue_count_wire[5][0] = prologue_count_inport[393+:3];
	assign prologue_count_wire[5][1] = prologue_count_inport[390+:3];
	assign prologue_count_wire[5][2] = prologue_count_inport[387+:3];
	assign prologue_count_wire[5][3] = prologue_count_inport[384+:3];
	assign prologue_count_wire[5][4] = prologue_count_inport[381+:3];
	assign prologue_count_wire[5][5] = prologue_count_inport[378+:3];
	assign prologue_count_wire[5][6] = prologue_count_inport[375+:3];
	assign prologue_count_wire[5][7] = prologue_count_inport[372+:3];
	assign prologue_count_wire[5][8] = prologue_count_inport[369+:3];
	assign prologue_count_wire[5][9] = prologue_count_inport[366+:3];
	assign prologue_count_wire[5][10] = prologue_count_inport[363+:3];
	assign prologue_count_wire[5][11] = prologue_count_inport[360+:3];
	assign prologue_count_wire[6][0] = prologue_count_inport[357+:3];
	assign prologue_count_wire[6][1] = prologue_count_inport[354+:3];
	assign prologue_count_wire[6][2] = prologue_count_inport[351+:3];
	assign prologue_count_wire[6][3] = prologue_count_inport[348+:3];
	assign prologue_count_wire[6][4] = prologue_count_inport[345+:3];
	assign prologue_count_wire[6][5] = prologue_count_inport[342+:3];
	assign prologue_count_wire[6][6] = prologue_count_inport[339+:3];
	assign prologue_count_wire[6][7] = prologue_count_inport[336+:3];
	assign prologue_count_wire[6][8] = prologue_count_inport[333+:3];
	assign prologue_count_wire[6][9] = prologue_count_inport[330+:3];
	assign prologue_count_wire[6][10] = prologue_count_inport[327+:3];
	assign prologue_count_wire[6][11] = prologue_count_inport[324+:3];
	assign prologue_count_wire[7][0] = prologue_count_inport[321+:3];
	assign prologue_count_wire[7][1] = prologue_count_inport[318+:3];
	assign prologue_count_wire[7][2] = prologue_count_inport[315+:3];
	assign prologue_count_wire[7][3] = prologue_count_inport[312+:3];
	assign prologue_count_wire[7][4] = prologue_count_inport[309+:3];
	assign prologue_count_wire[7][5] = prologue_count_inport[306+:3];
	assign prologue_count_wire[7][6] = prologue_count_inport[303+:3];
	assign prologue_count_wire[7][7] = prologue_count_inport[300+:3];
	assign prologue_count_wire[7][8] = prologue_count_inport[297+:3];
	assign prologue_count_wire[7][9] = prologue_count_inport[294+:3];
	assign prologue_count_wire[7][10] = prologue_count_inport[291+:3];
	assign prologue_count_wire[7][11] = prologue_count_inport[288+:3];
	assign prologue_count_wire[8][0] = prologue_count_inport[285+:3];
	assign prologue_count_wire[8][1] = prologue_count_inport[282+:3];
	assign prologue_count_wire[8][2] = prologue_count_inport[279+:3];
	assign prologue_count_wire[8][3] = prologue_count_inport[276+:3];
	assign prologue_count_wire[8][4] = prologue_count_inport[273+:3];
	assign prologue_count_wire[8][5] = prologue_count_inport[270+:3];
	assign prologue_count_wire[8][6] = prologue_count_inport[267+:3];
	assign prologue_count_wire[8][7] = prologue_count_inport[264+:3];
	assign prologue_count_wire[8][8] = prologue_count_inport[261+:3];
	assign prologue_count_wire[8][9] = prologue_count_inport[258+:3];
	assign prologue_count_wire[8][10] = prologue_count_inport[255+:3];
	assign prologue_count_wire[8][11] = prologue_count_inport[252+:3];
	assign prologue_count_wire[9][0] = prologue_count_inport[249+:3];
	assign prologue_count_wire[9][1] = prologue_count_inport[246+:3];
	assign prologue_count_wire[9][2] = prologue_count_inport[243+:3];
	assign prologue_count_wire[9][3] = prologue_count_inport[240+:3];
	assign prologue_count_wire[9][4] = prologue_count_inport[237+:3];
	assign prologue_count_wire[9][5] = prologue_count_inport[234+:3];
	assign prologue_count_wire[9][6] = prologue_count_inport[231+:3];
	assign prologue_count_wire[9][7] = prologue_count_inport[228+:3];
	assign prologue_count_wire[9][8] = prologue_count_inport[225+:3];
	assign prologue_count_wire[9][9] = prologue_count_inport[222+:3];
	assign prologue_count_wire[9][10] = prologue_count_inport[219+:3];
	assign prologue_count_wire[9][11] = prologue_count_inport[216+:3];
	assign prologue_count_wire[10][0] = prologue_count_inport[213+:3];
	assign prologue_count_wire[10][1] = prologue_count_inport[210+:3];
	assign prologue_count_wire[10][2] = prologue_count_inport[207+:3];
	assign prologue_count_wire[10][3] = prologue_count_inport[204+:3];
	assign prologue_count_wire[10][4] = prologue_count_inport[201+:3];
	assign prologue_count_wire[10][5] = prologue_count_inport[198+:3];
	assign prologue_count_wire[10][6] = prologue_count_inport[195+:3];
	assign prologue_count_wire[10][7] = prologue_count_inport[192+:3];
	assign prologue_count_wire[10][8] = prologue_count_inport[189+:3];
	assign prologue_count_wire[10][9] = prologue_count_inport[186+:3];
	assign prologue_count_wire[10][10] = prologue_count_inport[183+:3];
	assign prologue_count_wire[10][11] = prologue_count_inport[180+:3];
	assign prologue_count_wire[11][0] = prologue_count_inport[177+:3];
	assign prologue_count_wire[11][1] = prologue_count_inport[174+:3];
	assign prologue_count_wire[11][2] = prologue_count_inport[171+:3];
	assign prologue_count_wire[11][3] = prologue_count_inport[168+:3];
	assign prologue_count_wire[11][4] = prologue_count_inport[165+:3];
	assign prologue_count_wire[11][5] = prologue_count_inport[162+:3];
	assign prologue_count_wire[11][6] = prologue_count_inport[159+:3];
	assign prologue_count_wire[11][7] = prologue_count_inport[156+:3];
	assign prologue_count_wire[11][8] = prologue_count_inport[153+:3];
	assign prologue_count_wire[11][9] = prologue_count_inport[150+:3];
	assign prologue_count_wire[11][10] = prologue_count_inport[147+:3];
	assign prologue_count_wire[11][11] = prologue_count_inport[144+:3];
	assign prologue_count_wire[12][0] = prologue_count_inport[141+:3];
	assign prologue_count_wire[12][1] = prologue_count_inport[138+:3];
	assign prologue_count_wire[12][2] = prologue_count_inport[135+:3];
	assign prologue_count_wire[12][3] = prologue_count_inport[132+:3];
	assign prologue_count_wire[12][4] = prologue_count_inport[129+:3];
	assign prologue_count_wire[12][5] = prologue_count_inport[126+:3];
	assign prologue_count_wire[12][6] = prologue_count_inport[123+:3];
	assign prologue_count_wire[12][7] = prologue_count_inport[120+:3];
	assign prologue_count_wire[12][8] = prologue_count_inport[117+:3];
	assign prologue_count_wire[12][9] = prologue_count_inport[114+:3];
	assign prologue_count_wire[12][10] = prologue_count_inport[111+:3];
	assign prologue_count_wire[12][11] = prologue_count_inport[108+:3];
	assign prologue_count_wire[13][0] = prologue_count_inport[105+:3];
	assign prologue_count_wire[13][1] = prologue_count_inport[102+:3];
	assign prologue_count_wire[13][2] = prologue_count_inport[99+:3];
	assign prologue_count_wire[13][3] = prologue_count_inport[96+:3];
	assign prologue_count_wire[13][4] = prologue_count_inport[93+:3];
	assign prologue_count_wire[13][5] = prologue_count_inport[90+:3];
	assign prologue_count_wire[13][6] = prologue_count_inport[87+:3];
	assign prologue_count_wire[13][7] = prologue_count_inport[84+:3];
	assign prologue_count_wire[13][8] = prologue_count_inport[81+:3];
	assign prologue_count_wire[13][9] = prologue_count_inport[78+:3];
	assign prologue_count_wire[13][10] = prologue_count_inport[75+:3];
	assign prologue_count_wire[13][11] = prologue_count_inport[72+:3];
	assign prologue_count_wire[14][0] = prologue_count_inport[69+:3];
	assign prologue_count_wire[14][1] = prologue_count_inport[66+:3];
	assign prologue_count_wire[14][2] = prologue_count_inport[63+:3];
	assign prologue_count_wire[14][3] = prologue_count_inport[60+:3];
	assign prologue_count_wire[14][4] = prologue_count_inport[57+:3];
	assign prologue_count_wire[14][5] = prologue_count_inport[54+:3];
	assign prologue_count_wire[14][6] = prologue_count_inport[51+:3];
	assign prologue_count_wire[14][7] = prologue_count_inport[48+:3];
	assign prologue_count_wire[14][8] = prologue_count_inport[45+:3];
	assign prologue_count_wire[14][9] = prologue_count_inport[42+:3];
	assign prologue_count_wire[14][10] = prologue_count_inport[39+:3];
	assign prologue_count_wire[14][11] = prologue_count_inport[36+:3];
	assign prologue_count_wire[15][0] = prologue_count_inport[33+:3];
	assign prologue_count_wire[15][1] = prologue_count_inport[30+:3];
	assign prologue_count_wire[15][2] = prologue_count_inport[27+:3];
	assign prologue_count_wire[15][3] = prologue_count_inport[24+:3];
	assign prologue_count_wire[15][4] = prologue_count_inport[21+:3];
	assign prologue_count_wire[15][5] = prologue_count_inport[18+:3];
	assign prologue_count_wire[15][6] = prologue_count_inport[15+:3];
	assign prologue_count_wire[15][7] = prologue_count_inport[12+:3];
	assign prologue_count_wire[15][8] = prologue_count_inport[9+:3];
	assign prologue_count_wire[15][9] = prologue_count_inport[6+:3];
	assign prologue_count_wire[15][10] = prologue_count_inport[3+:3];
	assign prologue_count_wire[15][11] = prologue_count_inport[0+:3];
	initial _sv2v_0 = 0;
endmodule
module RegisterFile__623beae0d94a5e78 (
	clk,
	raddr,
	rdata,
	reset,
	waddr,
	wdata,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] raddr;
	output reg [18:0] rdata;
	input wire [0:0] reset;
	input wire [0:0] waddr;
	input wire [18:0] wdata;
	input wire [0:0] wen;
	localparam [0:0] __const__rd_ports_at_up_rf_read = 1'd1;
	localparam [0:0] __const__wr_ports_at_up_rf_write = 1'd1;
	reg [18:0] regs [0:1];
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_rf_read
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__rd_ports_at_up_rf_read; i = i + 1'd1)
				rdata[sv2v_cast_1(i) * 19+:19] = regs[raddr[sv2v_cast_1(i)+:1]];
		end
	end
	always @(posedge clk) begin : up_rf_write
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__wr_ports_at_up_rf_write; i = i + 1'd1)
				if (wen[sv2v_cast_1(i)+:1])
					regs[waddr[sv2v_cast_1(i)+:1]] <= wdata[sv2v_cast_1(i) * 19+:19];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module NormalQueueDpathRTL__7005ba6d696ad624 (
	clk,
	raddr,
	recv_msg,
	reset,
	send_msg,
	waddr,
	wen
);
	input wire [0:0] clk;
	input wire [0:0] raddr;
	input wire [18:0] recv_msg;
	input wire [0:0] reset;
	output wire [18:0] send_msg;
	input wire [0:0] waddr;
	input wire [0:0] wen;
	wire [0:0] rf__clk;
	wire [0:0] rf__raddr;
	wire [18:0] rf__rdata;
	wire [0:0] rf__reset;
	wire [0:0] rf__waddr;
	wire [18:0] rf__wdata;
	wire [0:0] rf__wen;
	RegisterFile__623beae0d94a5e78 rf(
		.clk(rf__clk),
		.raddr(rf__raddr),
		.rdata(rf__rdata),
		.reset(rf__reset),
		.waddr(rf__waddr),
		.wdata(rf__wdata),
		.wen(rf__wen)
	);
	assign rf__clk = clk;
	assign rf__reset = reset;
	assign rf__raddr[0+:1] = raddr;
	assign send_msg = rf__rdata[0+:19];
	assign rf__wen[0+:1] = wen;
	assign rf__waddr[0+:1] = waddr;
	assign rf__wdata[0+:19] = recv_msg;
endmodule
module NormalQueueRTL__7005ba6d696ad624 (
	clk,
	count,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	output wire [1:0] count;
	input wire [0:0] reset;
	input wire [18:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [18:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] ctrl__clk;
	wire [1:0] ctrl__count;
	wire [0:0] ctrl__raddr;
	wire [0:0] ctrl__recv_rdy;
	wire [0:0] ctrl__recv_val;
	wire [0:0] ctrl__reset;
	wire [0:0] ctrl__send_rdy;
	wire [0:0] ctrl__send_val;
	wire [0:0] ctrl__waddr;
	wire [0:0] ctrl__wen;
	NormalQueueCtrlRTL__num_entries_2 ctrl(
		.clk(ctrl__clk),
		.count(ctrl__count),
		.raddr(ctrl__raddr),
		.recv_rdy(ctrl__recv_rdy),
		.recv_val(ctrl__recv_val),
		.reset(ctrl__reset),
		.send_rdy(ctrl__send_rdy),
		.send_val(ctrl__send_val),
		.waddr(ctrl__waddr),
		.wen(ctrl__wen)
	);
	wire [0:0] dpath__clk;
	wire [0:0] dpath__raddr;
	wire [18:0] dpath__recv_msg;
	wire [0:0] dpath__reset;
	wire [18:0] dpath__send_msg;
	wire [0:0] dpath__waddr;
	wire [0:0] dpath__wen;
	NormalQueueDpathRTL__7005ba6d696ad624 dpath(
		.clk(dpath__clk),
		.raddr(dpath__raddr),
		.recv_msg(dpath__recv_msg),
		.reset(dpath__reset),
		.send_msg(dpath__send_msg),
		.waddr(dpath__waddr),
		.wen(dpath__wen)
	);
	assign ctrl__clk = clk;
	assign ctrl__reset = reset;
	assign dpath__clk = clk;
	assign dpath__reset = reset;
	assign dpath__wen = ctrl__wen;
	assign dpath__waddr = ctrl__waddr;
	assign dpath__raddr = ctrl__raddr;
	assign ctrl__recv_val = recv__val;
	assign recv__rdy = ctrl__recv_rdy;
	assign dpath__recv_msg = recv__msg;
	assign send__val = ctrl__send_val;
	assign ctrl__send_rdy = send__rdy;
	assign send__msg = dpath__send_msg;
	assign count = ctrl__count;
endmodule
module ChannelRTL__9bee7e9a6d716599 (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [18:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [18:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] queues__clk [0:0];
	wire [1:0] queues__count [0:0];
	wire [0:0] queues__reset [0:0];
	wire [18:0] queues__recv__msg [0:0];
	wire [0:0] queues__recv__rdy [0:0];
	wire [0:0] queues__recv__val [0:0];
	wire [18:0] queues__send__msg [0:0];
	wire [0:0] queues__send__rdy [0:0];
	wire [0:0] queues__send__val [0:0];
	NormalQueueRTL__7005ba6d696ad624 queues__0(
		.clk(queues__clk[0]),
		.count(queues__count[0]),
		.reset(queues__reset[0]),
		.recv__msg(queues__recv__msg[0]),
		.recv__rdy(queues__recv__rdy[0]),
		.recv__val(queues__recv__val[0]),
		.send__msg(queues__send__msg[0]),
		.send__rdy(queues__send__rdy[0]),
		.send__val(queues__send__val[0])
	);
	assign queues__clk[0] = clk;
	assign queues__reset[0] = reset;
	assign queues__recv__msg[0] = recv__msg;
	assign recv__rdy = queues__recv__rdy[0];
	assign queues__recv__val[0] = recv__val;
	assign send__msg = queues__send__msg[0];
	assign queues__send__rdy[0] = send__rdy;
	assign send__val = queues__send__val[0];
endmodule
module LinkOrRTL__1892d6ae310fbafd (
	clk,
	reset,
	recv_fu__msg,
	recv_fu__rdy,
	recv_fu__val,
	recv_xbar__msg,
	recv_xbar__rdy,
	recv_xbar__val,
	send__msg,
	send__rdy,
	send__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [18:0] recv_fu__msg;
	output reg [0:0] recv_fu__rdy;
	input wire [0:0] recv_fu__val;
	input wire [18:0] recv_xbar__msg;
	output reg [0:0] recv_xbar__rdy;
	input wire [0:0] recv_xbar__val;
	output reg [18:0] send__msg;
	input wire [0:0] send__rdy;
	output reg [0:0] send__val;
	always @(*) begin : process
		if (_sv2v_0)
			;
		send__msg = 19'h00000;
		send__msg[2] = recv_fu__msg[2] | recv_xbar__msg[2];
		send__msg[18-:16] = recv_xbar__msg[18-:16] | recv_fu__msg[18-:16];
		send__val = recv_fu__val | recv_xbar__val;
		recv_fu__rdy = send__rdy;
		recv_xbar__rdy = send__rdy;
	end
	initial _sv2v_0 = 0;
endmodule
module TileMultiTemplateRTL (
	cgra_id,
	clk,
	reset,
	tile_id,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_data__msg,
	recv_data__rdy,
	recv_data__val,
	recv_from_controller_pkt__msg,
	recv_from_controller_pkt__rdy,
	recv_from_controller_pkt__val,
	send_data__msg,
	send_data__rdy,
	send_data__val,
	send_to_controller_pkt__msg,
	send_to_controller_pkt__rdy,
	send_to_controller_pkt__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] cgra_id;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [4:0] tile_id;
	input wire [18:0] from_mem_rdata__msg;
	output wire [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [151:0] recv_data__msg;
	output wire [7:0] recv_data__rdy;
	input wire [7:0] recv_data__val;
	input wire [204:0] recv_from_controller_pkt__msg;
	output reg [0:0] recv_from_controller_pkt__rdy;
	input wire [0:0] recv_from_controller_pkt__val;
	output wire [151:0] send_data__msg;
	input wire [7:0] send_data__rdy;
	output wire [7:0] send_data__val;
	output reg [204:0] send_to_controller_pkt__msg;
	input wire [0:0] send_to_controller_pkt__rdy;
	output reg [0:0] send_to_controller_pkt__val;
	output wire [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output wire [0:0] to_mem_raddr__val;
	output wire [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output wire [0:0] to_mem_waddr__val;
	output wire [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output wire [0:0] to_mem_wdata__val;
	localparam [1:0] __const__CMD_CONFIG = 2'd3;
	localparam [2:0] __const__CMD_CONFIG_PROLOGUE_FU = 3'd4;
	localparam [2:0] __const__CMD_CONFIG_PROLOGUE_FU_CROSSBAR = 3'd5;
	localparam [2:0] __const__CMD_CONFIG_PROLOGUE_ROUTING_CROSSBAR = 3'd6;
	localparam [2:0] __const__CMD_CONFIG_TOTAL_CTRL_COUNT = 3'd7;
	localparam [3:0] __const__CMD_CONFIG_COUNT_PER_ITER = 4'd8;
	localparam [4:0] __const__CMD_GLOBAL_REDUCE_ADD_RESPONSE = 5'd20;
	localparam [4:0] __const__CMD_GLOBAL_REDUCE_MUL_RESPONSE = 5'd21;
	localparam [0:0] __const__CMD_LAUNCH = 1'd0;
	localparam [4:0] __const__CMD_CONFIG_LOOP_LOWER = 5'd28;
	localparam [4:0] __const__CMD_CONFIG_LOOP_UPPER = 5'd29;
	localparam [4:0] __const__CMD_CONFIG_LOOP_STEP = 5'd30;
	localparam [3:0] __const__CMD_CONST = 4'd13;
	reg [0:0] element_done;
	reg [0:0] fu_crossbar_done;
	reg [0:0] routing_crossbar_done;
	wire [0:0] const_mem__clear;
	wire [0:0] const_mem__clk;
	reg [0:0] const_mem__ctrl_proceed;
	wire [0:0] const_mem__reset;
	reg [18:0] const_mem__recv_const__msg;
	wire [0:0] const_mem__recv_const__rdy;
	reg [0:0] const_mem__recv_const__val;
	wire [18:0] const_mem__send_const__msg;
	wire [0:0] const_mem__send_const__rdy;
	wire [0:0] const_mem__send_const__val;
	ConstQueueDynamicRTL__74d089d6856f632e const_mem(
		.clear(const_mem__clear),
		.clk(const_mem__clk),
		.ctrl_proceed(const_mem__ctrl_proceed),
		.reset(const_mem__reset),
		.recv_const__msg(const_mem__recv_const__msg),
		.recv_const__rdy(const_mem__recv_const__rdy),
		.recv_const__val(const_mem__recv_const__val),
		.send_const__msg(const_mem__send_const__msg),
		.send_const__rdy(const_mem__send_const__rdy),
		.send_const__val(const_mem__send_const__val)
	);
	wire [0:0] ctrl_mem__cgra_id;
	wire [0:0] ctrl_mem__clk;
	wire [3:0] ctrl_mem__ctrl_addr_outport;
	wire [2:0] ctrl_mem__prologue_count_outport_fu;
	wire [95:0] ctrl_mem__prologue_count_outport_fu_crossbar;
	wire [575:0] ctrl_mem__prologue_count_outport_routing_crossbar;
	wire [0:0] ctrl_mem__reset;
	wire [4:0] ctrl_mem__tile_id;
	wire [179:0] ctrl_mem__recv_from_element__msg;
	wire [0:0] ctrl_mem__recv_from_element__rdy;
	wire [0:0] ctrl_mem__recv_from_element__val;
	reg [204:0] ctrl_mem__recv_pkt_from_controller__msg;
	wire [0:0] ctrl_mem__recv_pkt_from_controller__rdy;
	reg [0:0] ctrl_mem__recv_pkt_from_controller__val;
	wire [142:0] ctrl_mem__send_ctrl__msg;
	reg [0:0] ctrl_mem__send_ctrl__rdy;
	wire [0:0] ctrl_mem__send_ctrl__val;
	wire [204:0] ctrl_mem__send_pkt_to_controller__msg;
	reg [0:0] ctrl_mem__send_pkt_to_controller__rdy;
	wire [0:0] ctrl_mem__send_pkt_to_controller__val;
	wire [179:0] ctrl_mem__send_to_element__msg;
	wire [0:0] ctrl_mem__send_to_element__rdy;
	wire [0:0] ctrl_mem__send_to_element__val;
	CtrlMemDynamicRTL__8a2d65fb454003f3 ctrl_mem(
		.cgra_id(ctrl_mem__cgra_id),
		.clk(ctrl_mem__clk),
		.ctrl_addr_outport(ctrl_mem__ctrl_addr_outport),
		.prologue_count_outport_fu(ctrl_mem__prologue_count_outport_fu),
		.prologue_count_outport_fu_crossbar(ctrl_mem__prologue_count_outport_fu_crossbar),
		.prologue_count_outport_routing_crossbar(ctrl_mem__prologue_count_outport_routing_crossbar),
		.reset(ctrl_mem__reset),
		.tile_id(ctrl_mem__tile_id),
		.recv_from_element__msg(ctrl_mem__recv_from_element__msg),
		.recv_from_element__rdy(ctrl_mem__recv_from_element__rdy),
		.recv_from_element__val(ctrl_mem__recv_from_element__val),
		.recv_pkt_from_controller__msg(ctrl_mem__recv_pkt_from_controller__msg),
		.recv_pkt_from_controller__rdy(ctrl_mem__recv_pkt_from_controller__rdy),
		.recv_pkt_from_controller__val(ctrl_mem__recv_pkt_from_controller__val),
		.send_ctrl__msg(ctrl_mem__send_ctrl__msg),
		.send_ctrl__rdy(ctrl_mem__send_ctrl__rdy),
		.send_ctrl__val(ctrl_mem__send_ctrl__val),
		.send_pkt_to_controller__msg(ctrl_mem__send_pkt_to_controller__msg),
		.send_pkt_to_controller__rdy(ctrl_mem__send_pkt_to_controller__rdy),
		.send_pkt_to_controller__val(ctrl_mem__send_pkt_to_controller__val),
		.send_to_element__msg(ctrl_mem__send_to_element__msg),
		.send_to_element__rdy(ctrl_mem__send_to_element__rdy),
		.send_to_element__val(ctrl_mem__send_to_element__val)
	);
	wire [14:0] element__clear;
	wire [0:0] element__clk;
	wire [3:0] element__ctrl_addr_inport;
	wire [2:0] element__prologue_count_inport;
	wire [0:0] element__reset;
	wire [4:0] element__tile_id;
	wire [284:0] element__from_mem_rdata__msg;
	wire [14:0] element__from_mem_rdata__rdy;
	wire [14:0] element__from_mem_rdata__val;
	wire [18:0] element__recv_const__msg;
	wire [0:0] element__recv_const__rdy;
	wire [0:0] element__recv_const__val;
	wire [179:0] element__recv_from_ctrl_mem__msg;
	wire [0:0] element__recv_from_ctrl_mem__rdy;
	wire [0:0] element__recv_from_ctrl_mem__val;
	wire [75:0] element__recv_in__msg;
	wire [3:0] element__recv_in__rdy;
	wire [3:0] element__recv_in__val;
	reg [142:0] element__recv_opt__msg;
	wire [0:0] element__recv_opt__rdy;
	reg [0:0] element__recv_opt__val;
	wire [204:0] element__recv_pkt_from_controller__msg;
	wire [0:0] element__recv_pkt_from_controller__rdy;
	wire [0:0] element__recv_pkt_from_controller__val;
	wire [37:0] element__send_out__msg;
	wire [1:0] element__send_out__rdy;
	wire [1:0] element__send_out__val;
	wire [179:0] element__send_to_ctrl_mem__msg;
	wire [0:0] element__send_to_ctrl_mem__rdy;
	wire [0:0] element__send_to_ctrl_mem__val;
	wire [119:0] element__to_mem_raddr__msg;
	wire [14:0] element__to_mem_raddr__rdy;
	wire [14:0] element__to_mem_raddr__val;
	wire [119:0] element__to_mem_waddr__msg;
	wire [14:0] element__to_mem_waddr__rdy;
	wire [14:0] element__to_mem_waddr__val;
	wire [284:0] element__to_mem_wdata__msg;
	wire [14:0] element__to_mem_wdata__rdy;
	wire [14:0] element__to_mem_wdata__val;
	MultiTemplateRTL__e2562c566908f837 element(
		.clear(element__clear),
		.clk(element__clk),
		.ctrl_addr_inport(element__ctrl_addr_inport),
		.prologue_count_inport(element__prologue_count_inport),
		.reset(element__reset),
		.tile_id(element__tile_id),
		.from_mem_rdata__msg(element__from_mem_rdata__msg),
		.from_mem_rdata__rdy(element__from_mem_rdata__rdy),
		.from_mem_rdata__val(element__from_mem_rdata__val),
		.recv_const__msg(element__recv_const__msg),
		.recv_const__rdy(element__recv_const__rdy),
		.recv_const__val(element__recv_const__val),
		.recv_from_ctrl_mem__msg(element__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(element__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(element__recv_from_ctrl_mem__val),
		.recv_in__msg(element__recv_in__msg),
		.recv_in__rdy(element__recv_in__rdy),
		.recv_in__val(element__recv_in__val),
		.recv_opt__msg(element__recv_opt__msg),
		.recv_opt__rdy(element__recv_opt__rdy),
		.recv_opt__val(element__recv_opt__val),
		.recv_pkt_from_controller__msg(element__recv_pkt_from_controller__msg),
		.recv_pkt_from_controller__rdy(element__recv_pkt_from_controller__rdy),
		.recv_pkt_from_controller__val(element__recv_pkt_from_controller__val),
		.send_out__msg(element__send_out__msg),
		.send_out__rdy(element__send_out__rdy),
		.send_out__val(element__send_out__val),
		.send_to_ctrl_mem__msg(element__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(element__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(element__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(element__to_mem_raddr__msg),
		.to_mem_raddr__rdy(element__to_mem_raddr__rdy),
		.to_mem_raddr__val(element__to_mem_raddr__val),
		.to_mem_waddr__msg(element__to_mem_waddr__msg),
		.to_mem_waddr__rdy(element__to_mem_waddr__rdy),
		.to_mem_waddr__val(element__to_mem_waddr__val),
		.to_mem_wdata__msg(element__to_mem_wdata__msg),
		.to_mem_wdata__rdy(element__to_mem_wdata__rdy),
		.to_mem_wdata__val(element__to_mem_wdata__val)
	);
	wire [0:0] fu_crossbar__cgra_id;
	wire [0:0] fu_crossbar__clear;
	wire [0:0] fu_crossbar__clk;
	reg [0:0] fu_crossbar__compute_done;
	wire [0:0] fu_crossbar__crossbar_id;
	wire [23:0] fu_crossbar__crossbar_outport;
	wire [3:0] fu_crossbar__ctrl_addr_inport;
	wire [95:0] fu_crossbar__prologue_count_inport;
	wire [0:0] fu_crossbar__reset;
	wire [4:0] fu_crossbar__tile_id;
	wire [37:0] fu_crossbar__recv_data__msg;
	wire [1:0] fu_crossbar__recv_data__rdy;
	wire [1:0] fu_crossbar__recv_data__val;
	reg [142:0] fu_crossbar__recv_opt__msg;
	wire [0:0] fu_crossbar__recv_opt__rdy;
	reg [0:0] fu_crossbar__recv_opt__val;
	wire [227:0] fu_crossbar__send_data__msg;
	wire [11:0] fu_crossbar__send_data__rdy;
	wire [11:0] fu_crossbar__send_data__val;
	CrossbarRTL__115b6fc3183e8f59 fu_crossbar(
		.cgra_id(fu_crossbar__cgra_id),
		.clear(fu_crossbar__clear),
		.clk(fu_crossbar__clk),
		.compute_done(fu_crossbar__compute_done),
		.crossbar_id(fu_crossbar__crossbar_id),
		.crossbar_outport(fu_crossbar__crossbar_outport),
		.ctrl_addr_inport(fu_crossbar__ctrl_addr_inport),
		.prologue_count_inport(fu_crossbar__prologue_count_inport),
		.reset(fu_crossbar__reset),
		.tile_id(fu_crossbar__tile_id),
		.recv_data__msg(fu_crossbar__recv_data__msg),
		.recv_data__rdy(fu_crossbar__recv_data__rdy),
		.recv_data__val(fu_crossbar__recv_data__val),
		.recv_opt__msg(fu_crossbar__recv_opt__msg),
		.recv_opt__rdy(fu_crossbar__recv_opt__rdy),
		.recv_opt__val(fu_crossbar__recv_opt__val),
		.send_data__msg(fu_crossbar__send_data__msg),
		.send_data__rdy(fu_crossbar__send_data__rdy),
		.send_data__val(fu_crossbar__send_data__val)
	);
	wire [0:0] register_cluster__clk;
	wire [142:0] register_cluster__inport_opt;
	wire [0:0] register_cluster__reset;
	wire [75:0] register_cluster__recv_data_from_const__msg;
	wire [3:0] register_cluster__recv_data_from_const__rdy;
	wire [3:0] register_cluster__recv_data_from_const__val;
	wire [75:0] register_cluster__recv_data_from_fu_crossbar__msg;
	wire [3:0] register_cluster__recv_data_from_fu_crossbar__rdy;
	wire [3:0] register_cluster__recv_data_from_fu_crossbar__val;
	wire [75:0] register_cluster__recv_data_from_routing_crossbar__msg;
	wire [3:0] register_cluster__recv_data_from_routing_crossbar__rdy;
	wire [3:0] register_cluster__recv_data_from_routing_crossbar__val;
	wire [75:0] register_cluster__send_data_to_fu__msg;
	wire [3:0] register_cluster__send_data_to_fu__rdy;
	wire [3:0] register_cluster__send_data_to_fu__val;
	wire [75:0] register_cluster__send_data_to_routing_crossbar__msg;
	wire [3:0] register_cluster__send_data_to_routing_crossbar__rdy;
	wire [3:0] register_cluster__send_data_to_routing_crossbar__val;
	RegisterClusterRTL__8e4daa051299f03b register_cluster(
		.clk(register_cluster__clk),
		.inport_opt(register_cluster__inport_opt),
		.reset(register_cluster__reset),
		.recv_data_from_const__msg(register_cluster__recv_data_from_const__msg),
		.recv_data_from_const__rdy(register_cluster__recv_data_from_const__rdy),
		.recv_data_from_const__val(register_cluster__recv_data_from_const__val),
		.recv_data_from_fu_crossbar__msg(register_cluster__recv_data_from_fu_crossbar__msg),
		.recv_data_from_fu_crossbar__rdy(register_cluster__recv_data_from_fu_crossbar__rdy),
		.recv_data_from_fu_crossbar__val(register_cluster__recv_data_from_fu_crossbar__val),
		.recv_data_from_routing_crossbar__msg(register_cluster__recv_data_from_routing_crossbar__msg),
		.recv_data_from_routing_crossbar__rdy(register_cluster__recv_data_from_routing_crossbar__rdy),
		.recv_data_from_routing_crossbar__val(register_cluster__recv_data_from_routing_crossbar__val),
		.send_data_to_fu__msg(register_cluster__send_data_to_fu__msg),
		.send_data_to_fu__rdy(register_cluster__send_data_to_fu__rdy),
		.send_data_to_fu__val(register_cluster__send_data_to_fu__val),
		.send_data_to_routing_crossbar__msg(register_cluster__send_data_to_routing_crossbar__msg),
		.send_data_to_routing_crossbar__rdy(register_cluster__send_data_to_routing_crossbar__rdy),
		.send_data_to_routing_crossbar__val(register_cluster__send_data_to_routing_crossbar__val)
	);
	wire [0:0] routing_crossbar__cgra_id;
	wire [0:0] routing_crossbar__clear;
	wire [0:0] routing_crossbar__clk;
	reg [0:0] routing_crossbar__compute_done;
	wire [0:0] routing_crossbar__crossbar_id;
	wire [47:0] routing_crossbar__crossbar_outport;
	wire [3:0] routing_crossbar__ctrl_addr_inport;
	wire [575:0] routing_crossbar__prologue_count_inport;
	wire [0:0] routing_crossbar__reset;
	wire [4:0] routing_crossbar__tile_id;
	wire [227:0] routing_crossbar__recv_data__msg;
	wire [11:0] routing_crossbar__recv_data__rdy;
	wire [11:0] routing_crossbar__recv_data__val;
	reg [142:0] routing_crossbar__recv_opt__msg;
	wire [0:0] routing_crossbar__recv_opt__rdy;
	reg [0:0] routing_crossbar__recv_opt__val;
	wire [227:0] routing_crossbar__send_data__msg;
	wire [11:0] routing_crossbar__send_data__rdy;
	wire [11:0] routing_crossbar__send_data__val;
	CrossbarRTL__e0c19995a0db79d1 routing_crossbar(
		.cgra_id(routing_crossbar__cgra_id),
		.clear(routing_crossbar__clear),
		.clk(routing_crossbar__clk),
		.compute_done(routing_crossbar__compute_done),
		.crossbar_id(routing_crossbar__crossbar_id),
		.crossbar_outport(routing_crossbar__crossbar_outport),
		.ctrl_addr_inport(routing_crossbar__ctrl_addr_inport),
		.prologue_count_inport(routing_crossbar__prologue_count_inport),
		.reset(routing_crossbar__reset),
		.tile_id(routing_crossbar__tile_id),
		.recv_data__msg(routing_crossbar__recv_data__msg),
		.recv_data__rdy(routing_crossbar__recv_data__rdy),
		.recv_data__val(routing_crossbar__recv_data__val),
		.recv_opt__msg(routing_crossbar__recv_opt__msg),
		.recv_opt__rdy(routing_crossbar__recv_opt__rdy),
		.recv_opt__val(routing_crossbar__recv_opt__val),
		.send_data__msg(routing_crossbar__send_data__msg),
		.send_data__rdy(routing_crossbar__send_data__rdy),
		.send_data__val(routing_crossbar__send_data__val)
	);
	wire [0:0] tile_in_channel__clk [0:7];
	wire [0:0] tile_in_channel__reset [0:7];
	wire [18:0] tile_in_channel__recv__msg [0:7];
	wire [0:0] tile_in_channel__recv__rdy [0:7];
	wire [0:0] tile_in_channel__recv__val [0:7];
	wire [18:0] tile_in_channel__send__msg [0:7];
	wire [0:0] tile_in_channel__send__rdy [0:7];
	wire [0:0] tile_in_channel__send__val [0:7];
	ChannelRTL__9bee7e9a6d716599 tile_in_channel__0(
		.clk(tile_in_channel__clk[0]),
		.reset(tile_in_channel__reset[0]),
		.recv__msg(tile_in_channel__recv__msg[0]),
		.recv__rdy(tile_in_channel__recv__rdy[0]),
		.recv__val(tile_in_channel__recv__val[0]),
		.send__msg(tile_in_channel__send__msg[0]),
		.send__rdy(tile_in_channel__send__rdy[0]),
		.send__val(tile_in_channel__send__val[0])
	);
	ChannelRTL__9bee7e9a6d716599 tile_in_channel__1(
		.clk(tile_in_channel__clk[1]),
		.reset(tile_in_channel__reset[1]),
		.recv__msg(tile_in_channel__recv__msg[1]),
		.recv__rdy(tile_in_channel__recv__rdy[1]),
		.recv__val(tile_in_channel__recv__val[1]),
		.send__msg(tile_in_channel__send__msg[1]),
		.send__rdy(tile_in_channel__send__rdy[1]),
		.send__val(tile_in_channel__send__val[1])
	);
	ChannelRTL__9bee7e9a6d716599 tile_in_channel__2(
		.clk(tile_in_channel__clk[2]),
		.reset(tile_in_channel__reset[2]),
		.recv__msg(tile_in_channel__recv__msg[2]),
		.recv__rdy(tile_in_channel__recv__rdy[2]),
		.recv__val(tile_in_channel__recv__val[2]),
		.send__msg(tile_in_channel__send__msg[2]),
		.send__rdy(tile_in_channel__send__rdy[2]),
		.send__val(tile_in_channel__send__val[2])
	);
	ChannelRTL__9bee7e9a6d716599 tile_in_channel__3(
		.clk(tile_in_channel__clk[3]),
		.reset(tile_in_channel__reset[3]),
		.recv__msg(tile_in_channel__recv__msg[3]),
		.recv__rdy(tile_in_channel__recv__rdy[3]),
		.recv__val(tile_in_channel__recv__val[3]),
		.send__msg(tile_in_channel__send__msg[3]),
		.send__rdy(tile_in_channel__send__rdy[3]),
		.send__val(tile_in_channel__send__val[3])
	);
	ChannelRTL__9bee7e9a6d716599 tile_in_channel__4(
		.clk(tile_in_channel__clk[4]),
		.reset(tile_in_channel__reset[4]),
		.recv__msg(tile_in_channel__recv__msg[4]),
		.recv__rdy(tile_in_channel__recv__rdy[4]),
		.recv__val(tile_in_channel__recv__val[4]),
		.send__msg(tile_in_channel__send__msg[4]),
		.send__rdy(tile_in_channel__send__rdy[4]),
		.send__val(tile_in_channel__send__val[4])
	);
	ChannelRTL__9bee7e9a6d716599 tile_in_channel__5(
		.clk(tile_in_channel__clk[5]),
		.reset(tile_in_channel__reset[5]),
		.recv__msg(tile_in_channel__recv__msg[5]),
		.recv__rdy(tile_in_channel__recv__rdy[5]),
		.recv__val(tile_in_channel__recv__val[5]),
		.send__msg(tile_in_channel__send__msg[5]),
		.send__rdy(tile_in_channel__send__rdy[5]),
		.send__val(tile_in_channel__send__val[5])
	);
	ChannelRTL__9bee7e9a6d716599 tile_in_channel__6(
		.clk(tile_in_channel__clk[6]),
		.reset(tile_in_channel__reset[6]),
		.recv__msg(tile_in_channel__recv__msg[6]),
		.recv__rdy(tile_in_channel__recv__rdy[6]),
		.recv__val(tile_in_channel__recv__val[6]),
		.send__msg(tile_in_channel__send__msg[6]),
		.send__rdy(tile_in_channel__send__rdy[6]),
		.send__val(tile_in_channel__send__val[6])
	);
	ChannelRTL__9bee7e9a6d716599 tile_in_channel__7(
		.clk(tile_in_channel__clk[7]),
		.reset(tile_in_channel__reset[7]),
		.recv__msg(tile_in_channel__recv__msg[7]),
		.recv__rdy(tile_in_channel__recv__rdy[7]),
		.recv__val(tile_in_channel__recv__val[7]),
		.send__msg(tile_in_channel__send__msg[7]),
		.send__rdy(tile_in_channel__send__rdy[7]),
		.send__val(tile_in_channel__send__val[7])
	);
	wire [0:0] tile_out_or_link__clk [0:7];
	wire [0:0] tile_out_or_link__reset [0:7];
	wire [18:0] tile_out_or_link__recv_fu__msg [0:7];
	wire [0:0] tile_out_or_link__recv_fu__rdy [0:7];
	wire [0:0] tile_out_or_link__recv_fu__val [0:7];
	wire [18:0] tile_out_or_link__recv_xbar__msg [0:7];
	wire [0:0] tile_out_or_link__recv_xbar__rdy [0:7];
	wire [0:0] tile_out_or_link__recv_xbar__val [0:7];
	wire [18:0] tile_out_or_link__send__msg [0:7];
	wire [0:0] tile_out_or_link__send__rdy [0:7];
	wire [0:0] tile_out_or_link__send__val [0:7];
	LinkOrRTL__1892d6ae310fbafd tile_out_or_link__0(
		.clk(tile_out_or_link__clk[0]),
		.reset(tile_out_or_link__reset[0]),
		.recv_fu__msg(tile_out_or_link__recv_fu__msg[0]),
		.recv_fu__rdy(tile_out_or_link__recv_fu__rdy[0]),
		.recv_fu__val(tile_out_or_link__recv_fu__val[0]),
		.recv_xbar__msg(tile_out_or_link__recv_xbar__msg[0]),
		.recv_xbar__rdy(tile_out_or_link__recv_xbar__rdy[0]),
		.recv_xbar__val(tile_out_or_link__recv_xbar__val[0]),
		.send__msg(tile_out_or_link__send__msg[0]),
		.send__rdy(tile_out_or_link__send__rdy[0]),
		.send__val(tile_out_or_link__send__val[0])
	);
	LinkOrRTL__1892d6ae310fbafd tile_out_or_link__1(
		.clk(tile_out_or_link__clk[1]),
		.reset(tile_out_or_link__reset[1]),
		.recv_fu__msg(tile_out_or_link__recv_fu__msg[1]),
		.recv_fu__rdy(tile_out_or_link__recv_fu__rdy[1]),
		.recv_fu__val(tile_out_or_link__recv_fu__val[1]),
		.recv_xbar__msg(tile_out_or_link__recv_xbar__msg[1]),
		.recv_xbar__rdy(tile_out_or_link__recv_xbar__rdy[1]),
		.recv_xbar__val(tile_out_or_link__recv_xbar__val[1]),
		.send__msg(tile_out_or_link__send__msg[1]),
		.send__rdy(tile_out_or_link__send__rdy[1]),
		.send__val(tile_out_or_link__send__val[1])
	);
	LinkOrRTL__1892d6ae310fbafd tile_out_or_link__2(
		.clk(tile_out_or_link__clk[2]),
		.reset(tile_out_or_link__reset[2]),
		.recv_fu__msg(tile_out_or_link__recv_fu__msg[2]),
		.recv_fu__rdy(tile_out_or_link__recv_fu__rdy[2]),
		.recv_fu__val(tile_out_or_link__recv_fu__val[2]),
		.recv_xbar__msg(tile_out_or_link__recv_xbar__msg[2]),
		.recv_xbar__rdy(tile_out_or_link__recv_xbar__rdy[2]),
		.recv_xbar__val(tile_out_or_link__recv_xbar__val[2]),
		.send__msg(tile_out_or_link__send__msg[2]),
		.send__rdy(tile_out_or_link__send__rdy[2]),
		.send__val(tile_out_or_link__send__val[2])
	);
	LinkOrRTL__1892d6ae310fbafd tile_out_or_link__3(
		.clk(tile_out_or_link__clk[3]),
		.reset(tile_out_or_link__reset[3]),
		.recv_fu__msg(tile_out_or_link__recv_fu__msg[3]),
		.recv_fu__rdy(tile_out_or_link__recv_fu__rdy[3]),
		.recv_fu__val(tile_out_or_link__recv_fu__val[3]),
		.recv_xbar__msg(tile_out_or_link__recv_xbar__msg[3]),
		.recv_xbar__rdy(tile_out_or_link__recv_xbar__rdy[3]),
		.recv_xbar__val(tile_out_or_link__recv_xbar__val[3]),
		.send__msg(tile_out_or_link__send__msg[3]),
		.send__rdy(tile_out_or_link__send__rdy[3]),
		.send__val(tile_out_or_link__send__val[3])
	);
	LinkOrRTL__1892d6ae310fbafd tile_out_or_link__4(
		.clk(tile_out_or_link__clk[4]),
		.reset(tile_out_or_link__reset[4]),
		.recv_fu__msg(tile_out_or_link__recv_fu__msg[4]),
		.recv_fu__rdy(tile_out_or_link__recv_fu__rdy[4]),
		.recv_fu__val(tile_out_or_link__recv_fu__val[4]),
		.recv_xbar__msg(tile_out_or_link__recv_xbar__msg[4]),
		.recv_xbar__rdy(tile_out_or_link__recv_xbar__rdy[4]),
		.recv_xbar__val(tile_out_or_link__recv_xbar__val[4]),
		.send__msg(tile_out_or_link__send__msg[4]),
		.send__rdy(tile_out_or_link__send__rdy[4]),
		.send__val(tile_out_or_link__send__val[4])
	);
	LinkOrRTL__1892d6ae310fbafd tile_out_or_link__5(
		.clk(tile_out_or_link__clk[5]),
		.reset(tile_out_or_link__reset[5]),
		.recv_fu__msg(tile_out_or_link__recv_fu__msg[5]),
		.recv_fu__rdy(tile_out_or_link__recv_fu__rdy[5]),
		.recv_fu__val(tile_out_or_link__recv_fu__val[5]),
		.recv_xbar__msg(tile_out_or_link__recv_xbar__msg[5]),
		.recv_xbar__rdy(tile_out_or_link__recv_xbar__rdy[5]),
		.recv_xbar__val(tile_out_or_link__recv_xbar__val[5]),
		.send__msg(tile_out_or_link__send__msg[5]),
		.send__rdy(tile_out_or_link__send__rdy[5]),
		.send__val(tile_out_or_link__send__val[5])
	);
	LinkOrRTL__1892d6ae310fbafd tile_out_or_link__6(
		.clk(tile_out_or_link__clk[6]),
		.reset(tile_out_or_link__reset[6]),
		.recv_fu__msg(tile_out_or_link__recv_fu__msg[6]),
		.recv_fu__rdy(tile_out_or_link__recv_fu__rdy[6]),
		.recv_fu__val(tile_out_or_link__recv_fu__val[6]),
		.recv_xbar__msg(tile_out_or_link__recv_xbar__msg[6]),
		.recv_xbar__rdy(tile_out_or_link__recv_xbar__rdy[6]),
		.recv_xbar__val(tile_out_or_link__recv_xbar__val[6]),
		.send__msg(tile_out_or_link__send__msg[6]),
		.send__rdy(tile_out_or_link__send__rdy[6]),
		.send__val(tile_out_or_link__send__val[6])
	);
	LinkOrRTL__1892d6ae310fbafd tile_out_or_link__7(
		.clk(tile_out_or_link__clk[7]),
		.reset(tile_out_or_link__reset[7]),
		.recv_fu__msg(tile_out_or_link__recv_fu__msg[7]),
		.recv_fu__rdy(tile_out_or_link__recv_fu__rdy[7]),
		.recv_fu__val(tile_out_or_link__recv_fu__val[7]),
		.recv_xbar__msg(tile_out_or_link__recv_xbar__msg[7]),
		.recv_xbar__rdy(tile_out_or_link__recv_xbar__rdy[7]),
		.recv_xbar__val(tile_out_or_link__recv_xbar__val[7]),
		.send__msg(tile_out_or_link__send__msg[7]),
		.send__rdy(tile_out_or_link__send__rdy[7]),
		.send__val(tile_out_or_link__send__val[7])
	);
	function automatic [5:0] sv2v_cast_6;
		input reg [5:0] inp;
		sv2v_cast_6 = inp;
	endfunction
	always @(*) begin : feed_pkt
		if (_sv2v_0)
			;
		ctrl_mem__recv_pkt_from_controller__msg = 205'h0000000000000000000000000000000000000000000000000000;
		const_mem__recv_const__msg = 19'h00000;
		ctrl_mem__recv_pkt_from_controller__val = 1'd0;
		const_mem__recv_const__val = 1'd0;
		recv_from_controller_pkt__rdy = 1'd0;
		if (recv_from_controller_pkt__val & ((((((((((((recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG)) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_FU))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_FU_CROSSBAR))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_ROUTING_CROSSBAR))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_TOTAL_CTRL_COUNT))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_COUNT_PER_ITER))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_ADD_RESPONSE))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_MUL_RESPONSE))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_LAUNCH))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_LOWER))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_UPPER))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_STEP)))) begin
			ctrl_mem__recv_pkt_from_controller__val = 1'd1;
			ctrl_mem__recv_pkt_from_controller__msg = recv_from_controller_pkt__msg;
			recv_from_controller_pkt__rdy = ctrl_mem__recv_pkt_from_controller__rdy;
		end
		else if (recv_from_controller_pkt__val & (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONST))) begin
			const_mem__recv_const__val = 1'd1;
			const_mem__recv_const__msg = recv_from_controller_pkt__msg[173-:19];
			recv_from_controller_pkt__rdy = const_mem__recv_const__rdy;
		end
	end
	always @(*) begin : notify_const_mem
		if (_sv2v_0)
			;
		const_mem__ctrl_proceed = ctrl_mem__send_ctrl__rdy & ctrl_mem__send_ctrl__val;
	end
	always @(*) begin : notify_crossbars_compute_status
		if (_sv2v_0)
			;
		routing_crossbar__compute_done = element_done;
		fu_crossbar__compute_done = element_done;
	end
	always @(*) begin : update_opt
		if (_sv2v_0)
			;
		element__recv_opt__msg = ctrl_mem__send_ctrl__msg;
		routing_crossbar__recv_opt__msg = ctrl_mem__send_ctrl__msg;
		fu_crossbar__recv_opt__msg = ctrl_mem__send_ctrl__msg;
		element__recv_opt__val = ctrl_mem__send_ctrl__val & ~element_done;
		routing_crossbar__recv_opt__val = ctrl_mem__send_ctrl__val & ~routing_crossbar_done;
		fu_crossbar__recv_opt__val = ctrl_mem__send_ctrl__val & ~fu_crossbar_done;
		ctrl_mem__send_ctrl__rdy = ((element__recv_opt__rdy | element_done) & (routing_crossbar__recv_opt__rdy | routing_crossbar_done)) & (fu_crossbar__recv_opt__rdy | fu_crossbar_done);
	end
	always @(*) begin : update_send_out_signal
		if (_sv2v_0)
			;
		send_to_controller_pkt__val = 1'd0;
		send_to_controller_pkt__msg = 205'h0000000000000000000000000000000000000000000000000000;
		if (ctrl_mem__send_pkt_to_controller__val) begin
			send_to_controller_pkt__val = 1'd1;
			send_to_controller_pkt__msg = ctrl_mem__send_pkt_to_controller__msg;
		end
		ctrl_mem__send_pkt_to_controller__rdy = send_to_controller_pkt__rdy;
	end
	always @(posedge clk) begin : already_done
		if (reset | ctrl_mem__send_ctrl__rdy) begin
			element_done <= 1'd0;
			fu_crossbar_done <= 1'd0;
			routing_crossbar_done <= 1'd0;
		end
		else begin
			if (element__recv_opt__rdy)
				element_done <= 1'd1;
			if (fu_crossbar__recv_opt__rdy)
				fu_crossbar_done <= 1'd1;
			if (routing_crossbar__recv_opt__rdy)
				routing_crossbar_done <= 1'd1;
		end
	end
	assign element__clk = clk;
	assign element__reset = reset;
	assign const_mem__clk = clk;
	assign const_mem__reset = reset;
	assign routing_crossbar__clk = clk;
	assign routing_crossbar__reset = reset;
	assign fu_crossbar__clk = clk;
	assign fu_crossbar__reset = reset;
	assign register_cluster__clk = clk;
	assign register_cluster__reset = reset;
	assign ctrl_mem__clk = clk;
	assign ctrl_mem__reset = reset;
	assign tile_in_channel__clk[0] = clk;
	assign tile_in_channel__reset[0] = reset;
	assign tile_in_channel__clk[1] = clk;
	assign tile_in_channel__reset[1] = reset;
	assign tile_in_channel__clk[2] = clk;
	assign tile_in_channel__reset[2] = reset;
	assign tile_in_channel__clk[3] = clk;
	assign tile_in_channel__reset[3] = reset;
	assign tile_in_channel__clk[4] = clk;
	assign tile_in_channel__reset[4] = reset;
	assign tile_in_channel__clk[5] = clk;
	assign tile_in_channel__reset[5] = reset;
	assign tile_in_channel__clk[6] = clk;
	assign tile_in_channel__reset[6] = reset;
	assign tile_in_channel__clk[7] = clk;
	assign tile_in_channel__reset[7] = reset;
	assign tile_out_or_link__clk[0] = clk;
	assign tile_out_or_link__reset[0] = reset;
	assign tile_out_or_link__clk[1] = clk;
	assign tile_out_or_link__reset[1] = reset;
	assign tile_out_or_link__clk[2] = clk;
	assign tile_out_or_link__reset[2] = reset;
	assign tile_out_or_link__clk[3] = clk;
	assign tile_out_or_link__reset[3] = reset;
	assign tile_out_or_link__clk[4] = clk;
	assign tile_out_or_link__reset[4] = reset;
	assign tile_out_or_link__clk[5] = clk;
	assign tile_out_or_link__reset[5] = reset;
	assign tile_out_or_link__clk[6] = clk;
	assign tile_out_or_link__reset[6] = reset;
	assign tile_out_or_link__clk[7] = clk;
	assign tile_out_or_link__reset[7] = reset;
	assign element__tile_id = tile_id;
	assign ctrl_mem__cgra_id = cgra_id;
	assign ctrl_mem__tile_id = tile_id;
	assign fu_crossbar__cgra_id = cgra_id;
	assign fu_crossbar__tile_id = tile_id;
	assign routing_crossbar__cgra_id = cgra_id;
	assign routing_crossbar__tile_id = tile_id;
	assign routing_crossbar__crossbar_id = 1'd0;
	assign fu_crossbar__crossbar_id = 1'd1;
	assign element__recv_const__msg = const_mem__send_const__msg;
	assign const_mem__send_const__rdy = element__recv_const__rdy;
	assign element__recv_const__val = const_mem__send_const__val;
	assign ctrl_mem__recv_from_element__msg = element__send_to_ctrl_mem__msg;
	assign element__send_to_ctrl_mem__rdy = ctrl_mem__recv_from_element__rdy;
	assign ctrl_mem__recv_from_element__val = element__send_to_ctrl_mem__val;
	assign element__recv_from_ctrl_mem__msg = ctrl_mem__send_to_element__msg;
	assign ctrl_mem__send_to_element__rdy = element__recv_from_ctrl_mem__rdy;
	assign element__recv_from_ctrl_mem__val = ctrl_mem__send_to_element__val;
	assign routing_crossbar__ctrl_addr_inport = ctrl_mem__ctrl_addr_outport;
	assign fu_crossbar__ctrl_addr_inport = ctrl_mem__ctrl_addr_outport;
	assign element__ctrl_addr_inport = ctrl_mem__ctrl_addr_outport;
	assign element__prologue_count_inport = ctrl_mem__prologue_count_outport_fu;
	assign routing_crossbar__prologue_count_inport[573+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[573+:3];
	assign routing_crossbar__prologue_count_inport[570+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[570+:3];
	assign routing_crossbar__prologue_count_inport[567+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[567+:3];
	assign routing_crossbar__prologue_count_inport[564+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[564+:3];
	assign routing_crossbar__prologue_count_inport[561+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[561+:3];
	assign routing_crossbar__prologue_count_inport[558+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[558+:3];
	assign routing_crossbar__prologue_count_inport[555+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[555+:3];
	assign routing_crossbar__prologue_count_inport[552+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[552+:3];
	assign routing_crossbar__prologue_count_inport[549+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[549+:3];
	assign routing_crossbar__prologue_count_inport[546+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[546+:3];
	assign routing_crossbar__prologue_count_inport[543+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[543+:3];
	assign routing_crossbar__prologue_count_inport[540+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[540+:3];
	assign fu_crossbar__prologue_count_inport[93+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[93+:3];
	assign fu_crossbar__prologue_count_inport[90+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[90+:3];
	assign routing_crossbar__prologue_count_inport[537+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[537+:3];
	assign routing_crossbar__prologue_count_inport[534+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[534+:3];
	assign routing_crossbar__prologue_count_inport[531+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[531+:3];
	assign routing_crossbar__prologue_count_inport[528+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[528+:3];
	assign routing_crossbar__prologue_count_inport[525+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[525+:3];
	assign routing_crossbar__prologue_count_inport[522+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[522+:3];
	assign routing_crossbar__prologue_count_inport[519+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[519+:3];
	assign routing_crossbar__prologue_count_inport[516+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[516+:3];
	assign routing_crossbar__prologue_count_inport[513+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[513+:3];
	assign routing_crossbar__prologue_count_inport[510+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[510+:3];
	assign routing_crossbar__prologue_count_inport[507+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[507+:3];
	assign routing_crossbar__prologue_count_inport[504+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[504+:3];
	assign fu_crossbar__prologue_count_inport[87+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[87+:3];
	assign fu_crossbar__prologue_count_inport[84+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[84+:3];
	assign routing_crossbar__prologue_count_inport[501+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[501+:3];
	assign routing_crossbar__prologue_count_inport[498+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[498+:3];
	assign routing_crossbar__prologue_count_inport[495+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[495+:3];
	assign routing_crossbar__prologue_count_inport[492+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[492+:3];
	assign routing_crossbar__prologue_count_inport[489+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[489+:3];
	assign routing_crossbar__prologue_count_inport[486+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[486+:3];
	assign routing_crossbar__prologue_count_inport[483+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[483+:3];
	assign routing_crossbar__prologue_count_inport[480+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[480+:3];
	assign routing_crossbar__prologue_count_inport[477+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[477+:3];
	assign routing_crossbar__prologue_count_inport[474+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[474+:3];
	assign routing_crossbar__prologue_count_inport[471+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[471+:3];
	assign routing_crossbar__prologue_count_inport[468+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[468+:3];
	assign fu_crossbar__prologue_count_inport[81+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[81+:3];
	assign fu_crossbar__prologue_count_inport[78+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[78+:3];
	assign routing_crossbar__prologue_count_inport[465+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[465+:3];
	assign routing_crossbar__prologue_count_inport[462+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[462+:3];
	assign routing_crossbar__prologue_count_inport[459+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[459+:3];
	assign routing_crossbar__prologue_count_inport[456+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[456+:3];
	assign routing_crossbar__prologue_count_inport[453+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[453+:3];
	assign routing_crossbar__prologue_count_inport[450+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[450+:3];
	assign routing_crossbar__prologue_count_inport[447+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[447+:3];
	assign routing_crossbar__prologue_count_inport[444+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[444+:3];
	assign routing_crossbar__prologue_count_inport[441+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[441+:3];
	assign routing_crossbar__prologue_count_inport[438+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[438+:3];
	assign routing_crossbar__prologue_count_inport[435+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[435+:3];
	assign routing_crossbar__prologue_count_inport[432+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[432+:3];
	assign fu_crossbar__prologue_count_inport[75+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[75+:3];
	assign fu_crossbar__prologue_count_inport[72+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[72+:3];
	assign routing_crossbar__prologue_count_inport[429+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[429+:3];
	assign routing_crossbar__prologue_count_inport[426+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[426+:3];
	assign routing_crossbar__prologue_count_inport[423+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[423+:3];
	assign routing_crossbar__prologue_count_inport[420+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[420+:3];
	assign routing_crossbar__prologue_count_inport[417+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[417+:3];
	assign routing_crossbar__prologue_count_inport[414+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[414+:3];
	assign routing_crossbar__prologue_count_inport[411+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[411+:3];
	assign routing_crossbar__prologue_count_inport[408+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[408+:3];
	assign routing_crossbar__prologue_count_inport[405+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[405+:3];
	assign routing_crossbar__prologue_count_inport[402+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[402+:3];
	assign routing_crossbar__prologue_count_inport[399+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[399+:3];
	assign routing_crossbar__prologue_count_inport[396+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[396+:3];
	assign fu_crossbar__prologue_count_inport[69+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[69+:3];
	assign fu_crossbar__prologue_count_inport[66+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[66+:3];
	assign routing_crossbar__prologue_count_inport[393+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[393+:3];
	assign routing_crossbar__prologue_count_inport[390+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[390+:3];
	assign routing_crossbar__prologue_count_inport[387+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[387+:3];
	assign routing_crossbar__prologue_count_inport[384+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[384+:3];
	assign routing_crossbar__prologue_count_inport[381+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[381+:3];
	assign routing_crossbar__prologue_count_inport[378+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[378+:3];
	assign routing_crossbar__prologue_count_inport[375+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[375+:3];
	assign routing_crossbar__prologue_count_inport[372+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[372+:3];
	assign routing_crossbar__prologue_count_inport[369+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[369+:3];
	assign routing_crossbar__prologue_count_inport[366+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[366+:3];
	assign routing_crossbar__prologue_count_inport[363+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[363+:3];
	assign routing_crossbar__prologue_count_inport[360+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[360+:3];
	assign fu_crossbar__prologue_count_inport[63+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[63+:3];
	assign fu_crossbar__prologue_count_inport[60+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[60+:3];
	assign routing_crossbar__prologue_count_inport[357+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[357+:3];
	assign routing_crossbar__prologue_count_inport[354+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[354+:3];
	assign routing_crossbar__prologue_count_inport[351+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[351+:3];
	assign routing_crossbar__prologue_count_inport[348+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[348+:3];
	assign routing_crossbar__prologue_count_inport[345+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[345+:3];
	assign routing_crossbar__prologue_count_inport[342+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[342+:3];
	assign routing_crossbar__prologue_count_inport[339+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[339+:3];
	assign routing_crossbar__prologue_count_inport[336+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[336+:3];
	assign routing_crossbar__prologue_count_inport[333+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[333+:3];
	assign routing_crossbar__prologue_count_inport[330+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[330+:3];
	assign routing_crossbar__prologue_count_inport[327+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[327+:3];
	assign routing_crossbar__prologue_count_inport[324+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[324+:3];
	assign fu_crossbar__prologue_count_inport[57+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[57+:3];
	assign fu_crossbar__prologue_count_inport[54+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[54+:3];
	assign routing_crossbar__prologue_count_inport[321+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[321+:3];
	assign routing_crossbar__prologue_count_inport[318+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[318+:3];
	assign routing_crossbar__prologue_count_inport[315+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[315+:3];
	assign routing_crossbar__prologue_count_inport[312+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[312+:3];
	assign routing_crossbar__prologue_count_inport[309+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[309+:3];
	assign routing_crossbar__prologue_count_inport[306+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[306+:3];
	assign routing_crossbar__prologue_count_inport[303+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[303+:3];
	assign routing_crossbar__prologue_count_inport[300+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[300+:3];
	assign routing_crossbar__prologue_count_inport[297+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[297+:3];
	assign routing_crossbar__prologue_count_inport[294+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[294+:3];
	assign routing_crossbar__prologue_count_inport[291+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[291+:3];
	assign routing_crossbar__prologue_count_inport[288+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[288+:3];
	assign fu_crossbar__prologue_count_inport[51+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[51+:3];
	assign fu_crossbar__prologue_count_inport[48+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[48+:3];
	assign routing_crossbar__prologue_count_inport[285+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[285+:3];
	assign routing_crossbar__prologue_count_inport[282+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[282+:3];
	assign routing_crossbar__prologue_count_inport[279+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[279+:3];
	assign routing_crossbar__prologue_count_inport[276+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[276+:3];
	assign routing_crossbar__prologue_count_inport[273+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[273+:3];
	assign routing_crossbar__prologue_count_inport[270+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[270+:3];
	assign routing_crossbar__prologue_count_inport[267+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[267+:3];
	assign routing_crossbar__prologue_count_inport[264+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[264+:3];
	assign routing_crossbar__prologue_count_inport[261+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[261+:3];
	assign routing_crossbar__prologue_count_inport[258+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[258+:3];
	assign routing_crossbar__prologue_count_inport[255+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[255+:3];
	assign routing_crossbar__prologue_count_inport[252+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[252+:3];
	assign fu_crossbar__prologue_count_inport[45+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[45+:3];
	assign fu_crossbar__prologue_count_inport[42+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[42+:3];
	assign routing_crossbar__prologue_count_inport[249+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[249+:3];
	assign routing_crossbar__prologue_count_inport[246+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[246+:3];
	assign routing_crossbar__prologue_count_inport[243+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[243+:3];
	assign routing_crossbar__prologue_count_inport[240+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[240+:3];
	assign routing_crossbar__prologue_count_inport[237+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[237+:3];
	assign routing_crossbar__prologue_count_inport[234+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[234+:3];
	assign routing_crossbar__prologue_count_inport[231+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[231+:3];
	assign routing_crossbar__prologue_count_inport[228+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[228+:3];
	assign routing_crossbar__prologue_count_inport[225+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[225+:3];
	assign routing_crossbar__prologue_count_inport[222+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[222+:3];
	assign routing_crossbar__prologue_count_inport[219+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[219+:3];
	assign routing_crossbar__prologue_count_inport[216+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[216+:3];
	assign fu_crossbar__prologue_count_inport[39+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[39+:3];
	assign fu_crossbar__prologue_count_inport[36+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[36+:3];
	assign routing_crossbar__prologue_count_inport[213+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[213+:3];
	assign routing_crossbar__prologue_count_inport[210+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[210+:3];
	assign routing_crossbar__prologue_count_inport[207+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[207+:3];
	assign routing_crossbar__prologue_count_inport[204+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[204+:3];
	assign routing_crossbar__prologue_count_inport[201+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[201+:3];
	assign routing_crossbar__prologue_count_inport[198+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[198+:3];
	assign routing_crossbar__prologue_count_inport[195+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[195+:3];
	assign routing_crossbar__prologue_count_inport[192+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[192+:3];
	assign routing_crossbar__prologue_count_inport[189+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[189+:3];
	assign routing_crossbar__prologue_count_inport[186+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[186+:3];
	assign routing_crossbar__prologue_count_inport[183+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[183+:3];
	assign routing_crossbar__prologue_count_inport[180+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[180+:3];
	assign fu_crossbar__prologue_count_inport[33+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[33+:3];
	assign fu_crossbar__prologue_count_inport[30+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[30+:3];
	assign routing_crossbar__prologue_count_inport[177+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[177+:3];
	assign routing_crossbar__prologue_count_inport[174+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[174+:3];
	assign routing_crossbar__prologue_count_inport[171+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[171+:3];
	assign routing_crossbar__prologue_count_inport[168+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[168+:3];
	assign routing_crossbar__prologue_count_inport[165+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[165+:3];
	assign routing_crossbar__prologue_count_inport[162+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[162+:3];
	assign routing_crossbar__prologue_count_inport[159+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[159+:3];
	assign routing_crossbar__prologue_count_inport[156+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[156+:3];
	assign routing_crossbar__prologue_count_inport[153+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[153+:3];
	assign routing_crossbar__prologue_count_inport[150+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[150+:3];
	assign routing_crossbar__prologue_count_inport[147+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[147+:3];
	assign routing_crossbar__prologue_count_inport[144+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[144+:3];
	assign fu_crossbar__prologue_count_inport[27+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[27+:3];
	assign fu_crossbar__prologue_count_inport[24+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[24+:3];
	assign routing_crossbar__prologue_count_inport[141+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[141+:3];
	assign routing_crossbar__prologue_count_inport[138+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[138+:3];
	assign routing_crossbar__prologue_count_inport[135+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[135+:3];
	assign routing_crossbar__prologue_count_inport[132+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[132+:3];
	assign routing_crossbar__prologue_count_inport[129+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[129+:3];
	assign routing_crossbar__prologue_count_inport[126+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[126+:3];
	assign routing_crossbar__prologue_count_inport[123+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[123+:3];
	assign routing_crossbar__prologue_count_inport[120+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[120+:3];
	assign routing_crossbar__prologue_count_inport[117+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[117+:3];
	assign routing_crossbar__prologue_count_inport[114+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[114+:3];
	assign routing_crossbar__prologue_count_inport[111+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[111+:3];
	assign routing_crossbar__prologue_count_inport[108+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[108+:3];
	assign fu_crossbar__prologue_count_inport[21+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[21+:3];
	assign fu_crossbar__prologue_count_inport[18+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[18+:3];
	assign routing_crossbar__prologue_count_inport[105+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[105+:3];
	assign routing_crossbar__prologue_count_inport[102+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[102+:3];
	assign routing_crossbar__prologue_count_inport[99+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[99+:3];
	assign routing_crossbar__prologue_count_inport[96+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[96+:3];
	assign routing_crossbar__prologue_count_inport[93+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[93+:3];
	assign routing_crossbar__prologue_count_inport[90+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[90+:3];
	assign routing_crossbar__prologue_count_inport[87+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[87+:3];
	assign routing_crossbar__prologue_count_inport[84+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[84+:3];
	assign routing_crossbar__prologue_count_inport[81+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[81+:3];
	assign routing_crossbar__prologue_count_inport[78+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[78+:3];
	assign routing_crossbar__prologue_count_inport[75+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[75+:3];
	assign routing_crossbar__prologue_count_inport[72+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[72+:3];
	assign fu_crossbar__prologue_count_inport[15+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[15+:3];
	assign fu_crossbar__prologue_count_inport[12+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[12+:3];
	assign routing_crossbar__prologue_count_inport[69+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[69+:3];
	assign routing_crossbar__prologue_count_inport[66+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[66+:3];
	assign routing_crossbar__prologue_count_inport[63+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[63+:3];
	assign routing_crossbar__prologue_count_inport[60+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[60+:3];
	assign routing_crossbar__prologue_count_inport[57+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[57+:3];
	assign routing_crossbar__prologue_count_inport[54+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[54+:3];
	assign routing_crossbar__prologue_count_inport[51+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[51+:3];
	assign routing_crossbar__prologue_count_inport[48+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[48+:3];
	assign routing_crossbar__prologue_count_inport[45+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[45+:3];
	assign routing_crossbar__prologue_count_inport[42+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[42+:3];
	assign routing_crossbar__prologue_count_inport[39+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[39+:3];
	assign routing_crossbar__prologue_count_inport[36+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[36+:3];
	assign fu_crossbar__prologue_count_inport[9+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[9+:3];
	assign fu_crossbar__prologue_count_inport[6+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[6+:3];
	assign routing_crossbar__prologue_count_inport[33+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[33+:3];
	assign routing_crossbar__prologue_count_inport[30+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[30+:3];
	assign routing_crossbar__prologue_count_inport[27+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[27+:3];
	assign routing_crossbar__prologue_count_inport[24+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[24+:3];
	assign routing_crossbar__prologue_count_inport[21+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[21+:3];
	assign routing_crossbar__prologue_count_inport[18+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[18+:3];
	assign routing_crossbar__prologue_count_inport[15+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[15+:3];
	assign routing_crossbar__prologue_count_inport[12+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[12+:3];
	assign routing_crossbar__prologue_count_inport[9+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[9+:3];
	assign routing_crossbar__prologue_count_inport[6+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[6+:3];
	assign routing_crossbar__prologue_count_inport[3+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[3+:3];
	assign routing_crossbar__prologue_count_inport[0+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[0+:3];
	assign fu_crossbar__prologue_count_inport[3+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[3+:3];
	assign fu_crossbar__prologue_count_inport[0+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[0+:3];
	assign element__to_mem_raddr__rdy[14+:1] = 1'd0;
	assign element__from_mem_rdata__val[14+:1] = 1'd0;
	assign element__from_mem_rdata__msg[266+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[14+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[14+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[13+:1] = 1'd0;
	assign element__from_mem_rdata__val[13+:1] = 1'd0;
	assign element__from_mem_rdata__msg[247+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[13+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[13+:1] = 1'd0;
	assign to_mem_raddr__msg = element__to_mem_raddr__msg[96+:8];
	assign element__to_mem_raddr__rdy[12+:1] = to_mem_raddr__rdy;
	assign to_mem_raddr__val = element__to_mem_raddr__val[12+:1];
	assign element__from_mem_rdata__msg[228+:19] = from_mem_rdata__msg;
	assign from_mem_rdata__rdy = element__from_mem_rdata__rdy[12+:1];
	assign element__from_mem_rdata__val[12+:1] = from_mem_rdata__val;
	assign to_mem_waddr__msg = element__to_mem_waddr__msg[96+:8];
	assign element__to_mem_waddr__rdy[12+:1] = to_mem_waddr__rdy;
	assign to_mem_waddr__val = element__to_mem_waddr__val[12+:1];
	assign to_mem_wdata__msg = element__to_mem_wdata__msg[228+:19];
	assign element__to_mem_wdata__rdy[12+:1] = to_mem_wdata__rdy;
	assign to_mem_wdata__val = element__to_mem_wdata__val[12+:1];
	assign element__to_mem_raddr__rdy[11+:1] = 1'd0;
	assign element__from_mem_rdata__val[11+:1] = 1'd0;
	assign element__from_mem_rdata__msg[209+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[11+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[11+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[10+:1] = 1'd0;
	assign element__from_mem_rdata__val[10+:1] = 1'd0;
	assign element__from_mem_rdata__msg[190+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[10+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[10+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[9+:1] = 1'd0;
	assign element__from_mem_rdata__val[9+:1] = 1'd0;
	assign element__from_mem_rdata__msg[171+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[9+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[9+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[8+:1] = 1'd0;
	assign element__from_mem_rdata__val[8+:1] = 1'd0;
	assign element__from_mem_rdata__msg[152+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[8+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[8+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[7+:1] = 1'd0;
	assign element__from_mem_rdata__val[7+:1] = 1'd0;
	assign element__from_mem_rdata__msg[133+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[7+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[7+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[6+:1] = 1'd0;
	assign element__from_mem_rdata__val[6+:1] = 1'd0;
	assign element__from_mem_rdata__msg[114+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[6+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[6+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[5+:1] = 1'd0;
	assign element__from_mem_rdata__val[5+:1] = 1'd0;
	assign element__from_mem_rdata__msg[95+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[5+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[5+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[4+:1] = 1'd0;
	assign element__from_mem_rdata__val[4+:1] = 1'd0;
	assign element__from_mem_rdata__msg[76+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[4+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[4+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[3+:1] = 1'd0;
	assign element__from_mem_rdata__val[3+:1] = 1'd0;
	assign element__from_mem_rdata__msg[57+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[3+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[3+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[2+:1] = 1'd0;
	assign element__from_mem_rdata__val[2+:1] = 1'd0;
	assign element__from_mem_rdata__msg[38+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[2+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[2+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[1+:1] = 1'd0;
	assign element__from_mem_rdata__val[1+:1] = 1'd0;
	assign element__from_mem_rdata__msg[19+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[1+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[1+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[0+:1] = 1'd0;
	assign element__from_mem_rdata__val[0+:1] = 1'd0;
	assign element__from_mem_rdata__msg[0+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[0+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[0+:1] = 1'd0;
	assign tile_in_channel__recv__msg[0] = recv_data__msg[133+:19];
	assign recv_data__rdy[7+:1] = tile_in_channel__recv__rdy[0];
	assign tile_in_channel__recv__val[0] = recv_data__val[7+:1];
	assign routing_crossbar__recv_data__msg[209+:19] = tile_in_channel__send__msg[0];
	assign tile_in_channel__send__rdy[0] = routing_crossbar__recv_data__rdy[11+:1];
	assign routing_crossbar__recv_data__val[11+:1] = tile_in_channel__send__val[0];
	assign tile_in_channel__recv__msg[1] = recv_data__msg[114+:19];
	assign recv_data__rdy[6+:1] = tile_in_channel__recv__rdy[1];
	assign tile_in_channel__recv__val[1] = recv_data__val[6+:1];
	assign routing_crossbar__recv_data__msg[190+:19] = tile_in_channel__send__msg[1];
	assign tile_in_channel__send__rdy[1] = routing_crossbar__recv_data__rdy[10+:1];
	assign routing_crossbar__recv_data__val[10+:1] = tile_in_channel__send__val[1];
	assign tile_in_channel__recv__msg[2] = recv_data__msg[95+:19];
	assign recv_data__rdy[5+:1] = tile_in_channel__recv__rdy[2];
	assign tile_in_channel__recv__val[2] = recv_data__val[5+:1];
	assign routing_crossbar__recv_data__msg[171+:19] = tile_in_channel__send__msg[2];
	assign tile_in_channel__send__rdy[2] = routing_crossbar__recv_data__rdy[9+:1];
	assign routing_crossbar__recv_data__val[9+:1] = tile_in_channel__send__val[2];
	assign tile_in_channel__recv__msg[3] = recv_data__msg[76+:19];
	assign recv_data__rdy[4+:1] = tile_in_channel__recv__rdy[3];
	assign tile_in_channel__recv__val[3] = recv_data__val[4+:1];
	assign routing_crossbar__recv_data__msg[152+:19] = tile_in_channel__send__msg[3];
	assign tile_in_channel__send__rdy[3] = routing_crossbar__recv_data__rdy[8+:1];
	assign routing_crossbar__recv_data__val[8+:1] = tile_in_channel__send__val[3];
	assign tile_in_channel__recv__msg[4] = recv_data__msg[57+:19];
	assign recv_data__rdy[3+:1] = tile_in_channel__recv__rdy[4];
	assign tile_in_channel__recv__val[4] = recv_data__val[3+:1];
	assign routing_crossbar__recv_data__msg[133+:19] = tile_in_channel__send__msg[4];
	assign tile_in_channel__send__rdy[4] = routing_crossbar__recv_data__rdy[7+:1];
	assign routing_crossbar__recv_data__val[7+:1] = tile_in_channel__send__val[4];
	assign tile_in_channel__recv__msg[5] = recv_data__msg[38+:19];
	assign recv_data__rdy[2+:1] = tile_in_channel__recv__rdy[5];
	assign tile_in_channel__recv__val[5] = recv_data__val[2+:1];
	assign routing_crossbar__recv_data__msg[114+:19] = tile_in_channel__send__msg[5];
	assign tile_in_channel__send__rdy[5] = routing_crossbar__recv_data__rdy[6+:1];
	assign routing_crossbar__recv_data__val[6+:1] = tile_in_channel__send__val[5];
	assign tile_in_channel__recv__msg[6] = recv_data__msg[19+:19];
	assign recv_data__rdy[1+:1] = tile_in_channel__recv__rdy[6];
	assign tile_in_channel__recv__val[6] = recv_data__val[1+:1];
	assign routing_crossbar__recv_data__msg[95+:19] = tile_in_channel__send__msg[6];
	assign tile_in_channel__send__rdy[6] = routing_crossbar__recv_data__rdy[5+:1];
	assign routing_crossbar__recv_data__val[5+:1] = tile_in_channel__send__val[6];
	assign tile_in_channel__recv__msg[7] = recv_data__msg[0+:19];
	assign recv_data__rdy[0+:1] = tile_in_channel__recv__rdy[7];
	assign tile_in_channel__recv__val[7] = recv_data__val[0+:1];
	assign routing_crossbar__recv_data__msg[76+:19] = tile_in_channel__send__msg[7];
	assign tile_in_channel__send__rdy[7] = routing_crossbar__recv_data__rdy[4+:1];
	assign routing_crossbar__recv_data__val[4+:1] = tile_in_channel__send__val[7];
	assign routing_crossbar__recv_data__msg[57+:19] = register_cluster__send_data_to_routing_crossbar__msg[57+:19];
	assign register_cluster__send_data_to_routing_crossbar__rdy[3+:1] = routing_crossbar__recv_data__rdy[3+:1];
	assign routing_crossbar__recv_data__val[3+:1] = register_cluster__send_data_to_routing_crossbar__val[3+:1];
	assign routing_crossbar__recv_data__msg[38+:19] = register_cluster__send_data_to_routing_crossbar__msg[38+:19];
	assign register_cluster__send_data_to_routing_crossbar__rdy[2+:1] = routing_crossbar__recv_data__rdy[2+:1];
	assign routing_crossbar__recv_data__val[2+:1] = register_cluster__send_data_to_routing_crossbar__val[2+:1];
	assign routing_crossbar__recv_data__msg[19+:19] = register_cluster__send_data_to_routing_crossbar__msg[19+:19];
	assign register_cluster__send_data_to_routing_crossbar__rdy[1+:1] = routing_crossbar__recv_data__rdy[1+:1];
	assign routing_crossbar__recv_data__val[1+:1] = register_cluster__send_data_to_routing_crossbar__val[1+:1];
	assign routing_crossbar__recv_data__msg[0+:19] = register_cluster__send_data_to_routing_crossbar__msg[0+:19];
	assign register_cluster__send_data_to_routing_crossbar__rdy[0+:1] = routing_crossbar__recv_data__rdy[0+:1];
	assign routing_crossbar__recv_data__val[0+:1] = register_cluster__send_data_to_routing_crossbar__val[0+:1];
	assign routing_crossbar__crossbar_outport[44+:4] = ctrl_mem__send_ctrl__msg[76+:4];
	assign fu_crossbar__crossbar_outport[22+:2] = ctrl_mem__send_ctrl__msg[52+:2];
	assign routing_crossbar__crossbar_outport[40+:4] = ctrl_mem__send_ctrl__msg[80+:4];
	assign fu_crossbar__crossbar_outport[20+:2] = ctrl_mem__send_ctrl__msg[54+:2];
	assign routing_crossbar__crossbar_outport[36+:4] = ctrl_mem__send_ctrl__msg[84+:4];
	assign fu_crossbar__crossbar_outport[18+:2] = ctrl_mem__send_ctrl__msg[56+:2];
	assign routing_crossbar__crossbar_outport[32+:4] = ctrl_mem__send_ctrl__msg[88+:4];
	assign fu_crossbar__crossbar_outport[16+:2] = ctrl_mem__send_ctrl__msg[58+:2];
	assign routing_crossbar__crossbar_outport[28+:4] = ctrl_mem__send_ctrl__msg[92+:4];
	assign fu_crossbar__crossbar_outport[14+:2] = ctrl_mem__send_ctrl__msg[60+:2];
	assign routing_crossbar__crossbar_outport[24+:4] = ctrl_mem__send_ctrl__msg[96+:4];
	assign fu_crossbar__crossbar_outport[12+:2] = ctrl_mem__send_ctrl__msg[62+:2];
	assign routing_crossbar__crossbar_outport[20+:4] = ctrl_mem__send_ctrl__msg[100+:4];
	assign fu_crossbar__crossbar_outport[10+:2] = ctrl_mem__send_ctrl__msg[64+:2];
	assign routing_crossbar__crossbar_outport[16+:4] = ctrl_mem__send_ctrl__msg[104+:4];
	assign fu_crossbar__crossbar_outport[8+:2] = ctrl_mem__send_ctrl__msg[66+:2];
	assign routing_crossbar__crossbar_outport[12+:4] = ctrl_mem__send_ctrl__msg[108+:4];
	assign fu_crossbar__crossbar_outport[6+:2] = ctrl_mem__send_ctrl__msg[68+:2];
	assign routing_crossbar__crossbar_outport[8+:4] = ctrl_mem__send_ctrl__msg[112+:4];
	assign fu_crossbar__crossbar_outport[4+:2] = ctrl_mem__send_ctrl__msg[70+:2];
	assign routing_crossbar__crossbar_outport[4+:4] = ctrl_mem__send_ctrl__msg[116+:4];
	assign fu_crossbar__crossbar_outport[2+:2] = ctrl_mem__send_ctrl__msg[72+:2];
	assign routing_crossbar__crossbar_outport[0+:4] = ctrl_mem__send_ctrl__msg[120+:4];
	assign fu_crossbar__crossbar_outport[0+:2] = ctrl_mem__send_ctrl__msg[74+:2];
	assign fu_crossbar__recv_data__msg[19+:19] = element__send_out__msg[19+:19];
	assign element__send_out__rdy[1+:1] = fu_crossbar__recv_data__rdy[1+:1];
	assign fu_crossbar__recv_data__val[1+:1] = element__send_out__val[1+:1];
	assign fu_crossbar__recv_data__msg[0+:19] = element__send_out__msg[0+:19];
	assign element__send_out__rdy[0+:1] = fu_crossbar__recv_data__rdy[0+:1];
	assign fu_crossbar__recv_data__val[0+:1] = element__send_out__val[0+:1];
	assign tile_out_or_link__recv_fu__msg[0] = fu_crossbar__send_data__msg[209+:19];
	assign fu_crossbar__send_data__rdy[11+:1] = tile_out_or_link__recv_fu__rdy[0];
	assign tile_out_or_link__recv_fu__val[0] = fu_crossbar__send_data__val[11+:1];
	assign tile_out_or_link__recv_xbar__msg[0] = routing_crossbar__send_data__msg[209+:19];
	assign routing_crossbar__send_data__rdy[11+:1] = tile_out_or_link__recv_xbar__rdy[0];
	assign tile_out_or_link__recv_xbar__val[0] = routing_crossbar__send_data__val[11+:1];
	assign send_data__msg[133+:19] = tile_out_or_link__send__msg[0];
	assign tile_out_or_link__send__rdy[0] = send_data__rdy[7+:1];
	assign send_data__val[7+:1] = tile_out_or_link__send__val[0];
	assign tile_out_or_link__recv_fu__msg[1] = fu_crossbar__send_data__msg[190+:19];
	assign fu_crossbar__send_data__rdy[10+:1] = tile_out_or_link__recv_fu__rdy[1];
	assign tile_out_or_link__recv_fu__val[1] = fu_crossbar__send_data__val[10+:1];
	assign tile_out_or_link__recv_xbar__msg[1] = routing_crossbar__send_data__msg[190+:19];
	assign routing_crossbar__send_data__rdy[10+:1] = tile_out_or_link__recv_xbar__rdy[1];
	assign tile_out_or_link__recv_xbar__val[1] = routing_crossbar__send_data__val[10+:1];
	assign send_data__msg[114+:19] = tile_out_or_link__send__msg[1];
	assign tile_out_or_link__send__rdy[1] = send_data__rdy[6+:1];
	assign send_data__val[6+:1] = tile_out_or_link__send__val[1];
	assign tile_out_or_link__recv_fu__msg[2] = fu_crossbar__send_data__msg[171+:19];
	assign fu_crossbar__send_data__rdy[9+:1] = tile_out_or_link__recv_fu__rdy[2];
	assign tile_out_or_link__recv_fu__val[2] = fu_crossbar__send_data__val[9+:1];
	assign tile_out_or_link__recv_xbar__msg[2] = routing_crossbar__send_data__msg[171+:19];
	assign routing_crossbar__send_data__rdy[9+:1] = tile_out_or_link__recv_xbar__rdy[2];
	assign tile_out_or_link__recv_xbar__val[2] = routing_crossbar__send_data__val[9+:1];
	assign send_data__msg[95+:19] = tile_out_or_link__send__msg[2];
	assign tile_out_or_link__send__rdy[2] = send_data__rdy[5+:1];
	assign send_data__val[5+:1] = tile_out_or_link__send__val[2];
	assign tile_out_or_link__recv_fu__msg[3] = fu_crossbar__send_data__msg[152+:19];
	assign fu_crossbar__send_data__rdy[8+:1] = tile_out_or_link__recv_fu__rdy[3];
	assign tile_out_or_link__recv_fu__val[3] = fu_crossbar__send_data__val[8+:1];
	assign tile_out_or_link__recv_xbar__msg[3] = routing_crossbar__send_data__msg[152+:19];
	assign routing_crossbar__send_data__rdy[8+:1] = tile_out_or_link__recv_xbar__rdy[3];
	assign tile_out_or_link__recv_xbar__val[3] = routing_crossbar__send_data__val[8+:1];
	assign send_data__msg[76+:19] = tile_out_or_link__send__msg[3];
	assign tile_out_or_link__send__rdy[3] = send_data__rdy[4+:1];
	assign send_data__val[4+:1] = tile_out_or_link__send__val[3];
	assign tile_out_or_link__recv_fu__msg[4] = fu_crossbar__send_data__msg[133+:19];
	assign fu_crossbar__send_data__rdy[7+:1] = tile_out_or_link__recv_fu__rdy[4];
	assign tile_out_or_link__recv_fu__val[4] = fu_crossbar__send_data__val[7+:1];
	assign tile_out_or_link__recv_xbar__msg[4] = routing_crossbar__send_data__msg[133+:19];
	assign routing_crossbar__send_data__rdy[7+:1] = tile_out_or_link__recv_xbar__rdy[4];
	assign tile_out_or_link__recv_xbar__val[4] = routing_crossbar__send_data__val[7+:1];
	assign send_data__msg[57+:19] = tile_out_or_link__send__msg[4];
	assign tile_out_or_link__send__rdy[4] = send_data__rdy[3+:1];
	assign send_data__val[3+:1] = tile_out_or_link__send__val[4];
	assign tile_out_or_link__recv_fu__msg[5] = fu_crossbar__send_data__msg[114+:19];
	assign fu_crossbar__send_data__rdy[6+:1] = tile_out_or_link__recv_fu__rdy[5];
	assign tile_out_or_link__recv_fu__val[5] = fu_crossbar__send_data__val[6+:1];
	assign tile_out_or_link__recv_xbar__msg[5] = routing_crossbar__send_data__msg[114+:19];
	assign routing_crossbar__send_data__rdy[6+:1] = tile_out_or_link__recv_xbar__rdy[5];
	assign tile_out_or_link__recv_xbar__val[5] = routing_crossbar__send_data__val[6+:1];
	assign send_data__msg[38+:19] = tile_out_or_link__send__msg[5];
	assign tile_out_or_link__send__rdy[5] = send_data__rdy[2+:1];
	assign send_data__val[2+:1] = tile_out_or_link__send__val[5];
	assign tile_out_or_link__recv_fu__msg[6] = fu_crossbar__send_data__msg[95+:19];
	assign fu_crossbar__send_data__rdy[5+:1] = tile_out_or_link__recv_fu__rdy[6];
	assign tile_out_or_link__recv_fu__val[6] = fu_crossbar__send_data__val[5+:1];
	assign tile_out_or_link__recv_xbar__msg[6] = routing_crossbar__send_data__msg[95+:19];
	assign routing_crossbar__send_data__rdy[5+:1] = tile_out_or_link__recv_xbar__rdy[6];
	assign tile_out_or_link__recv_xbar__val[6] = routing_crossbar__send_data__val[5+:1];
	assign send_data__msg[19+:19] = tile_out_or_link__send__msg[6];
	assign tile_out_or_link__send__rdy[6] = send_data__rdy[1+:1];
	assign send_data__val[1+:1] = tile_out_or_link__send__val[6];
	assign tile_out_or_link__recv_fu__msg[7] = fu_crossbar__send_data__msg[76+:19];
	assign fu_crossbar__send_data__rdy[4+:1] = tile_out_or_link__recv_fu__rdy[7];
	assign tile_out_or_link__recv_fu__val[7] = fu_crossbar__send_data__val[4+:1];
	assign tile_out_or_link__recv_xbar__msg[7] = routing_crossbar__send_data__msg[76+:19];
	assign routing_crossbar__send_data__rdy[4+:1] = tile_out_or_link__recv_xbar__rdy[7];
	assign tile_out_or_link__recv_xbar__val[7] = routing_crossbar__send_data__val[4+:1];
	assign send_data__msg[0+:19] = tile_out_or_link__send__msg[7];
	assign tile_out_or_link__send__rdy[7] = send_data__rdy[0+:1];
	assign send_data__val[0+:1] = tile_out_or_link__send__val[7];
	assign register_cluster__recv_data_from_routing_crossbar__msg[57+:19] = routing_crossbar__send_data__msg[57+:19];
	assign routing_crossbar__send_data__rdy[3+:1] = register_cluster__recv_data_from_routing_crossbar__rdy[3+:1];
	assign register_cluster__recv_data_from_routing_crossbar__val[3+:1] = routing_crossbar__send_data__val[3+:1];
	assign register_cluster__recv_data_from_fu_crossbar__msg[57+:19] = fu_crossbar__send_data__msg[57+:19];
	assign fu_crossbar__send_data__rdy[3+:1] = register_cluster__recv_data_from_fu_crossbar__rdy[3+:1];
	assign register_cluster__recv_data_from_fu_crossbar__val[3+:1] = fu_crossbar__send_data__val[3+:1];
	assign register_cluster__recv_data_from_const__msg[57+:19] = 19'h00000;
	assign register_cluster__recv_data_from_const__val[3+:1] = 1'd0;
	assign element__recv_in__msg[57+:19] = register_cluster__send_data_to_fu__msg[57+:19];
	assign register_cluster__send_data_to_fu__rdy[3+:1] = element__recv_in__rdy[3+:1];
	assign element__recv_in__val[3+:1] = register_cluster__send_data_to_fu__val[3+:1];
	assign register_cluster__inport_opt = ctrl_mem__send_ctrl__msg;
	assign register_cluster__recv_data_from_routing_crossbar__msg[38+:19] = routing_crossbar__send_data__msg[38+:19];
	assign routing_crossbar__send_data__rdy[2+:1] = register_cluster__recv_data_from_routing_crossbar__rdy[2+:1];
	assign register_cluster__recv_data_from_routing_crossbar__val[2+:1] = routing_crossbar__send_data__val[2+:1];
	assign register_cluster__recv_data_from_fu_crossbar__msg[38+:19] = fu_crossbar__send_data__msg[38+:19];
	assign fu_crossbar__send_data__rdy[2+:1] = register_cluster__recv_data_from_fu_crossbar__rdy[2+:1];
	assign register_cluster__recv_data_from_fu_crossbar__val[2+:1] = fu_crossbar__send_data__val[2+:1];
	assign register_cluster__recv_data_from_const__msg[38+:19] = 19'h00000;
	assign register_cluster__recv_data_from_const__val[2+:1] = 1'd0;
	assign element__recv_in__msg[38+:19] = register_cluster__send_data_to_fu__msg[38+:19];
	assign register_cluster__send_data_to_fu__rdy[2+:1] = element__recv_in__rdy[2+:1];
	assign element__recv_in__val[2+:1] = register_cluster__send_data_to_fu__val[2+:1];
	assign register_cluster__recv_data_from_routing_crossbar__msg[19+:19] = routing_crossbar__send_data__msg[19+:19];
	assign routing_crossbar__send_data__rdy[1+:1] = register_cluster__recv_data_from_routing_crossbar__rdy[1+:1];
	assign register_cluster__recv_data_from_routing_crossbar__val[1+:1] = routing_crossbar__send_data__val[1+:1];
	assign register_cluster__recv_data_from_fu_crossbar__msg[19+:19] = fu_crossbar__send_data__msg[19+:19];
	assign fu_crossbar__send_data__rdy[1+:1] = register_cluster__recv_data_from_fu_crossbar__rdy[1+:1];
	assign register_cluster__recv_data_from_fu_crossbar__val[1+:1] = fu_crossbar__send_data__val[1+:1];
	assign register_cluster__recv_data_from_const__msg[19+:19] = 19'h00000;
	assign register_cluster__recv_data_from_const__val[1+:1] = 1'd0;
	assign element__recv_in__msg[19+:19] = register_cluster__send_data_to_fu__msg[19+:19];
	assign register_cluster__send_data_to_fu__rdy[1+:1] = element__recv_in__rdy[1+:1];
	assign element__recv_in__val[1+:1] = register_cluster__send_data_to_fu__val[1+:1];
	assign register_cluster__recv_data_from_routing_crossbar__msg[0+:19] = routing_crossbar__send_data__msg[0+:19];
	assign routing_crossbar__send_data__rdy[0+:1] = register_cluster__recv_data_from_routing_crossbar__rdy[0+:1];
	assign register_cluster__recv_data_from_routing_crossbar__val[0+:1] = routing_crossbar__send_data__val[0+:1];
	assign register_cluster__recv_data_from_fu_crossbar__msg[0+:19] = fu_crossbar__send_data__msg[0+:19];
	assign fu_crossbar__send_data__rdy[0+:1] = register_cluster__recv_data_from_fu_crossbar__rdy[0+:1];
	assign register_cluster__recv_data_from_fu_crossbar__val[0+:1] = fu_crossbar__send_data__val[0+:1];
	assign register_cluster__recv_data_from_const__msg[0+:19] = 19'h00000;
	assign register_cluster__recv_data_from_const__val[0+:1] = 1'd0;
	assign element__recv_in__msg[0+:19] = register_cluster__send_data_to_fu__msg[0+:19];
	assign register_cluster__send_data_to_fu__rdy[0+:1] = element__recv_in__rdy[0+:1];
	assign element__recv_in__val[0+:1] = register_cluster__send_data_to_fu__val[0+:1];
	assign element__clear[14+:1] = 1'd0;
	assign element__clear[13+:1] = 1'd0;
	assign element__clear[12+:1] = 1'd0;
	assign element__clear[11+:1] = 1'd0;
	assign element__clear[10+:1] = 1'd0;
	assign element__clear[9+:1] = 1'd0;
	assign element__clear[8+:1] = 1'd0;
	assign element__clear[7+:1] = 1'd0;
	assign element__clear[6+:1] = 1'd0;
	assign element__clear[5+:1] = 1'd0;
	assign element__clear[4+:1] = 1'd0;
	assign element__clear[3+:1] = 1'd0;
	assign element__clear[2+:1] = 1'd0;
	assign element__clear[1+:1] = 1'd0;
	assign element__clear[0+:1] = 1'd0;
	assign fu_crossbar__clear = 1'd0;
	assign routing_crossbar__clear = 1'd0;
	initial _sv2v_0 = 0;
endmodule
