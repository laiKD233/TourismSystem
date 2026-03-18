import request, { post, get, postForm } from "@/utils/request";
// 登陆
export const login = (params) => post("/login", params)
//登出
export const logout = () => get("/login/logout")
//获取登陆用户信息
export const getUser = () => get("/user/getUserInfo")
//修改个人信息
export const setUserInfo = (params) => post("/user/setUserInfo", params)
//修改个人头像
export const setUserAvatar = (params) => get("/user/setUserAvatar", params)

export const changePassword = (params) => post("/user/changePassword", params)
//保存用户
export const saveUser = (params) => post("/user/saveUser", params)
//获取邮箱验证码
export const getEmailReg = (params) => get("/user/getEmailReg", params)
//忘记密码
export const forgetPassword = (params) => post("/user/forgetPassword", params)
//获取轮播图
export const getSysRotationsList = (params) => get("/rotations/getSysRotationsList", params)
//获取首页景点
export const getSysAttractionsIndex = (params) => get("/attractions/getSysAttractionsIndex", params)
//获取用户数量
export const getUserCount = (params) => get("/user/getUserCount", params)
//获取首页路线
export const getSysLineIndex = (params) => get("/line/getSysLineIndex", params)
//查询景点
export const getSysAttractionsPage = (params) => post("/attractions/getSysAttractionsPage", params)
//根据id查询景点
export const getSysAttractionsById = (params) => get("/attractions/getSysAttractionsById", params)
//查询旅游线路
export const getSysLinePage = (params) => post("/line/getSysLinePage", params)
//根据id查询旅游线路
export const getSysLineById = (params) => get("/line/getSysLineById", params)
//查询酒店
export const getSysHotelPage = (params) => post("/hotel/getSysHotelPage", params)
//根据id查询酒店
export const getSysHotelById = (params) => get("/hotel/getSysHotelById", params)
//后去列表
export const getSysAttractionsList = (params) => get("/attractions/getSysAttractionsList", params)
//查询资讯
export const getSysForumPage = (params) => post("/forum/getSysForumPage", params)
//根据id查询资讯
export const getSysForumById = (params) => get("/forum/getSysForumById", params)
//查询收藏
export const getSysFavorPage = (params) => post("/favor/getSysFavorPage", params)
//根据id查询收藏
export const getSysFavorById = (params) => get("/favor/getSysFavorById", params)
//保存收藏
export const saveSysFavor = (params) => post("/favor/saveSysFavor", params)
//更新收藏
export const editSysFavor = (params) => post("/favor/editSysFavor", params)
//删除SysFavor
export const removeSysFavor = (params) => get("/favor/removeSysFavor", params)
//获取收藏
export const getSysFavor = (params) => get("/favor/getSysFavor", params)
//查询景点预约
export const getSysAttractionOrderPage = (params) => post("/order/getSysAttractionOrderPage", params)
//保存景点预约
export const saveSysAttractionOrder = (params) => post("/order/saveSysAttractionOrder", params)
//更新景点预约
export const editSysAttractionOrder = (params) => post("/order/editSysAttractionOrder", params)
//获取房型
export const getSysHotelItemList = (params) => get("/item/getSysHotelItemList", params)
//查询酒店预约
export const getSysHotelOrderPage = (params) => post("/order/getSysHotelOrderPage", params)
//根据id查询酒店预约
export const getSysHotelOrderById = (params) => get("/order/getSysHotelOrderById", params)
//保存酒店预约
export const saveSysHotelOrder = (params) => post("/order/saveSysHotelOrder", params)
//更新酒店预约
export const editSysHotelOrder = (params) => post("/order/editSysHotelOrder", params)

//-------------------------------旅游线路订单---------------------------------------
//查询旅游线路订单
export const getSysLineOrderPage = (params) => post("/lineOrder/getSysLineOrderPage", params)
//根据id查询旅游线路订单
export const getSysLineOrderById = (params) => get("/lineOrder/getSysLineOrderById", params)
//创建旅游线路订单
export const saveSysLineOrder = (params) => post("/lineOrder/saveSysLineOrder", params)
//更新旅游线路订单状态 - 使用表单提交
export const updateSysLineOrderState = (params) => postForm("/lineOrder/updateSysLineOrderState", params)
//取消旅游线路订单 - 使用表单提交
export const cancelSysLineOrder = (params) => postForm("/lineOrder/cancelSysLineOrder", params)
//获取所有订单（调试用）
export const getAllOrders = () => get("/lineOrder/getAllOrders")

//查询评论
export const getSysCommentsPage = (params) => post("/comments/getSysCommentsPage", params)
//根据id查询评论
export const getSysCommentsById = (params) => get("/comments/getSysCommentsById", params)
//保存评论
export const saveSysComments = (params) => post("/comments/saveSysComments", params)
//更新评论
export const editSysComments = (params) => post("/comments/editSysComments", params)
//删除SysComments
export const removeSysComments = (params) => get("/comments/removeSysComments", params)

// 餐厅相关API
export const getRestaurantList = (params) => get("/restaurant/list", params)
export const getRestaurantById = (id) => get("/restaurant/" + id)

// 菜品相关API
export const getDishList = (params) => get("/dish/list", params)
export const getDishById = (id) => get("/dish/" + id)

// 餐厅评论相关API
export const getRestaurantCommentList = (params) => get("/restaurantComment/list", params)
export const saveRestaurantComment = (params) => post("/restaurantComment", params)
