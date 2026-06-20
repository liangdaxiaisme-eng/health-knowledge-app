/**
 * API 服务层 - ArkTS 兼容版本
 */
import { httpGet, httpPost, httpPut, httpDelete } from '../utils/HttpUtil';
import { User, Knowledge, Category, EmergencyPhone, PageResult, ApiResult } from '../models/Models';

// 登录响应
class LoginData {
  token: string = '';
  user: User = new User();
}

// 认证相关
export async function login(username: string, password: string): Promise<ApiResult<LoginData>> {
  const bodyObj: Record<string, string> = { 'username': username, 'password': password };
  return httpPost<LoginData>('/api/auth/login', bodyObj);
}

export async function register(data: Record<string, string | number>): Promise<ApiResult<void>> {
  return httpPost<void>('/api/auth/register', data);
}

export async function getUserInfo(): Promise<ApiResult<User>> {
  return httpGet<User>('/api/auth/info');
}

// 知识相关
export async function getPublishedKnowledge(
  page: number,
  size: number,
  categoryId?: number,
  keyword?: string
): Promise<ApiResult<PageResult<Knowledge>>> {
  const params = new Map<string, string>();
  params.set('page', page.toString());
  params.set('size', size.toString());
  if (categoryId !== undefined && categoryId > 0) {
    params.set('categoryId', categoryId.toString());
  }
  if (keyword !== undefined && keyword !== '') {
    params.set('keyword', keyword);
  }
  return httpGet<PageResult<Knowledge>>('/api/knowledge/published', params);
}

export async function getKnowledgeDetail(id: number): Promise<ApiResult<Knowledge>> {
  return httpGet<Knowledge>('/api/knowledge/published/' + id.toString());
}

export async function publishKnowledge(data: Record<string, string | number>): Promise<ApiResult<void>> {
  return httpPost<void>('/api/knowledge/publish', data);
}

export async function getMyKnowledge(page: number, size: number): Promise<ApiResult<PageResult<Knowledge>>> {
  const params = new Map<string, string>();
  params.set('page', page.toString());
  params.set('size', size.toString());
  return httpGet<PageResult<Knowledge>>('/api/knowledge/mine', params);
}

// 分类相关
export async function getCategories(): Promise<ApiResult<Category[]>> {
  return httpGet<Category[]>('/api/categories');
}

// 收藏相关
export async function addFavorite(knowledgeId: number): Promise<ApiResult<void>> {
  return httpPost<void>('/api/favorites/' + knowledgeId.toString());
}

export async function removeFavorite(knowledgeId: number): Promise<ApiResult<void>> {
  return httpDelete<void>('/api/favorites/' + knowledgeId.toString());
}

export async function getMyFavorites(): Promise<ApiResult<Knowledge[]>> {
  return httpGet<Knowledge[]>('/api/favorites');
}

export async function checkFavorite(knowledgeId: number): Promise<ApiResult<boolean>> {
  return httpGet<boolean>('/api/favorites/check/' + knowledgeId.toString());
}

// 急救电话
export async function getEmergencyPhones(): Promise<ApiResult<EmergencyPhone[]>> {
  return httpGet<EmergencyPhone[]>('/api/emergency/phones');
}

// 管理员
export async function getPendingUsers(page: number, size: number): Promise<ApiResult<PageResult<User>>> {
  const params = new Map<string, string>();
  params.set('page', page.toString());
  params.set('size', size.toString());
  return httpGet<PageResult<User>>('/api/admin/users/pending', params);
}

export async function auditUser(userId: number, status: number): Promise<ApiResult<void>> {
  const bodyObj: Record<string, number> = { 'userId': userId, 'status': status };
  return httpPut<void>('/api/admin/users/audit', undefined, bodyObj);
}

export async function getPendingKnowledge(page: number, size: number): Promise<ApiResult<PageResult<Knowledge>>> {
  const params = new Map<string, string>();
  params.set('page', page.toString());
  params.set('size', size.toString());
  return httpGet<PageResult<Knowledge>>('/api/knowledge/pending', params);
}

export async function auditKnowledge(id: number, status: number): Promise<ApiResult<void>> {
  const params = new Map<string, string>();
  params.set('status', status.toString());
  return httpPut<void>('/api/knowledge/audit/' + id.toString(), params);
}
