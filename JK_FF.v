// ============================================================
// 模組名稱：JK_FF
// 功能說明：
//   1. 本模組為「正緣觸發」JK 正反器（JK Flip-Flop）。
//   2. 在時脈 clk 的上升沿（posedge）進行狀態更新。
//   3. 提供非同步清除（active-low，訊號名稱為 reset_n）。
//      當 reset_n = 0 時，無論時脈為何，輸出 q 立即清為 0。
//
// JK 真值表（在 clk 上升沿且 reset_n = 1 時）：
//   J K | q(next)
//   ----+-----------------
//   0 0 | 保持原值
//   0 1 | 清除為 0
//   1 0 | 設為 1
//   1 1 | 反相（toggle）
// ============================================================
module JK_FF (
	input  wire clk,      // 時脈訊號：在上升沿觸發狀態改變
	input  wire reset_n,  // 非同步清除：低有效（0 時立即將 q 清為 0）
	input  wire J,        // JK 輸入 J
	input  wire K,        // JK 輸入 K
	output reg  q         // 正反器主輸出
);

	// --------------------------------------------------------
	// 正緣觸發 + 非同步低有效清除
	// 敏感度列表使用：posedge clk 或 negedge reset_n
	// --------------------------------------------------------
	always @(posedge clk or negedge reset_n) begin
		// reset_n 為 0 時優先清除輸出
		if (!reset_n) begin
			q <= 1'b0;
		end
		else begin
			// 依照 {J, K} 的組合決定下一個狀態
			case ({J, K})
				2'b00: q <= q;     // 保持原值
				2'b01: q <= 1'b0;  // 清除
				2'b10: q <= 1'b1;  // 設定
				2'b11: q <= ~q;    // 反相
				default: q <= q;   // 保險寫法（理論上不會進入）
			endcase
		end
	end

endmodule