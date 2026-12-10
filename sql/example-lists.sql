-- 中性形状示例：把你的 lists 查询喂成模板契约即可（本文件只是列序示范，不查真实业务表）
-- 输出列顺序即模板契约: lt c0 c1 c2 c3 c4 ln la lu
--   c0..c4 为前 5 张封面 URL（各自一列，空串在模板中跳过）；ln 条数；la 作者/来源可空；lu 跳转 URL
--   注: Glance FuncMap 无 splitList/seq，逗号拼串不可用，必须拆 5 列（可用 array_agg(...)[n] 按序取）
SELECT '' AS lt, '' AS c0, '' AS c1, '' AS c2, '' AS c3, '' AS c4, 0 AS ln, '' AS la, '' AS lu WHERE false;
