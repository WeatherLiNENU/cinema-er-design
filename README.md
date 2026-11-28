# 影院管理系统数据库设计

李俊杰（2024013250）

## E-R 图

![影院管理系统 E-R 图](ersolution.jpg)

[E-R 图直链](https://raw.githubusercontent.com/WeatherLiNENU/cinema-er-design/main/ersolution.jpg) · [头歌提交文本](submission.txt)

| 联系 | 1 端 | N 端 | 业务规则 |
| --- | --- | --- | --- |
| 购买 | 顾客 | 电影票 | 顾客可以购买多张票，每张票由一位顾客购买。 |
| 属于 | 排场 | 电影票 | 一个排场对应多张票，每张票只属于一个排场。 |
| 放映 | 电影 | 排场 | 一部电影可以安排多个排场，每个排场放映一部电影。 |
| 位于 | 放映厅 | 排场 | 一个放映厅可以安排多个排场，每个排场在一个放映厅内放映。 |

## 关系模式

```text
movie(movie_ID,title,type,runtime,release_date,director,starring),主码:(movie_ID)
customer(c_ID,name,phone),主码:(c_ID)
hall(hall_ID,mode,capacity,location),主码:(hall_ID)
schedule(schedule_ID,date,time,price,number,movie_ID,hall_ID),主码:(schedule_ID); 外码:(movie_ID,hall_ID)
ticket(ticket_ID,seat_num,c_ID,schedule_ID),主码:(ticket_ID); 外码:(c_ID,schedule_ID)
```

四个联系的外码都放在多端。`schedule.movie_ID` 引用 `movie.movie_ID`，`schedule.hall_ID` 引用 `hall.hall_ID`。`ticket.c_ID` 引用 `customer.c_ID`，`ticket.schedule_ID` 引用 `schedule.schedule_ID`。四个外码均为必填项。`ticket` 对 `(schedule_ID, seat_num)` 设置唯一约束，同一排场的一个座位只能对应一张票。

## 附件

- [movie_db.sql](movie_db.sql) 为影院数据库建表脚本。[表清单截图](show_tables.png) 和 [外码查询截图](show_table_column.png) 对应此脚本。
- [cinema_er.png](cinema_er.png) 为正式 E-R 图的原始 PNG。[手写设计稿](%E8%AE%BE%E8%AE%A1%E6%89%8B%E7%A8%BF.jpg)、[Workbench 截图](ER.png)、[模型](db.mwb)、[模型备份](db.mwb.bak) 和 [Workbench 导出脚本](movie_db_foward.sql) 为早期材料。导出脚本的外码列尚未填齐。
- [rbac.sql](rbac.sql) 为同批提供的角色权限建表脚本。
