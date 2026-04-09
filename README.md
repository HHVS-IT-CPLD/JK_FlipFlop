# JK_FF 專案說明

本專案為使用 Verilog HDL 實作的 JK 正反器（JK Flip-Flop），並以 Intel Quartus 專案格式管理。設計重點為：

- 正緣觸發（posedge）
- 非同步低有效清除（active-low reset）
- 依 JK 真值表完成狀態更新

## 1. 專案目標

此專案用於練習與驗證時序電路設計，核心學習重點如下：

- 了解 JK 正反器在不同輸入組合下的狀態轉移
- 熟悉 Verilog 中時序區塊寫法
- 區分「同步」與「非同步」重置信號
- 透過 Quartus 完成編譯與實作（Fitting/Timing Analysis）

## 2. 功能規格

模組檔案：[JK_FF.v](JK_FF.v)

輸入與輸出定義：

- clk：時脈輸入，在上升沿觸發狀態更新
- reset_n：非同步清除，低有效（reset_n = 0 時立即清除）
- J：JK 輸入 J
- K：JK 輸入 K
- q：正反器輸出

行為規格：

- 當 reset_n = 0：q 立即變為 0（與 clk 無關）
- 當 reset_n = 1 且發生 clk 上升沿時：
  - J K = 00：保持原值
  - J K = 01：清除為 0
  - J K = 10：設為 1
  - J K = 11：反相（toggle）

## 3. RTL 設計說明

核心時序區塊使用以下敏感度列表：

- always @(posedge clk or negedge reset_n)

此寫法表示：

- 在 clk 上升沿進行一般狀態更新
- 在 reset_n 下降沿（變 0）時立即執行清除

因此該電路是「正緣觸發 JK FF + 非同步低有效清除」。

## 4. 專案結構

根目錄主要檔案與資料夾說明：

- [JK_FF.v](JK_FF.v)：主要 Verilog 模組（RTL）
- [JK_FF.qpf](JK_FF.qpf)：Quartus Project File
- [JK_FF.qsf](JK_FF.qsf)：Quartus Settings File（腳位、裝置、編譯設定等）
- [db](db/)：Quartus 編譯中間資料庫（可再生）
- [incremental_db](incremental_db/)：增量編譯資料（可再生）
- [output_files](output_files/)：編譯輸出報告與位元流檔案

output_files 中常見輸出：

- [output_files/JK_FF.flow.rpt](output_files/JK_FF.flow.rpt)：整體流程報告
- [output_files/JK_FF.fit.rpt](output_files/JK_FF.fit.rpt)：Fitter 報告
- [output_files/JK_FF.sta.rpt](output_files/JK_FF.sta.rpt)：時序分析（STA）報告
- [output_files/JK_FF.pof](output_files/JK_FF.pof)：燒錄檔（依裝置設定產生）

## 5. 建置與使用方式（Quartus）

1. 開啟 Quartus Prime。
2. 選擇 Open Project，開啟 [JK_FF.qpf](JK_FF.qpf)。
3. 確認 Top-level entity 為 JK_FF。
4. 執行 Compilation（Start Compilation）。
5. 編譯完成後，於 [output_files](output_files/) 查看報告與輸出檔。

## 6. 驗證建議

目前專案內未包含 testbench。建議新增模擬檔進行功能驗證，至少覆蓋以下情境：

- reset_n 在任意時間拉低，確認 q 立即清零
- reset_n = 1 時，依序測試 JK = 00、01、10、11
- 連續時脈下觀察 JK = 11 的 toggle 行為
- 在 reset 與時脈交界附近檢查波形穩定性

建議在波形中同時觀察：clk、reset_n、J、K、q。

## 7. 重要觀念

- 非同步 reset 的關鍵是敏感度列表包含 reset 的邊緣事件。
- `1'b0` 代表「1 個 bit 的二進位 0」，常用於清除單位元暫存器。
- 時序 always 區塊慣用非阻塞指派（<=）以符合硬體行為。

## 8. 可再擴充方向

- 新增 testbench 與自動化測試向量
- 加入同步 reset 版本，與非同步 reset 比較差異
- 封裝為可參數化模組（例如加入 enable）
- 建立報告頁面整理資源使用量與時序餘裕

---

若此專案用於課程繳交，建議一併附上：

- RTL 原始碼
- 模擬波形截圖
- 編譯成功截圖與重點報告摘要（Fitter/Timing）
