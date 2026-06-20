/**
 * 数据模型 - ArkTS 兼容版本
 */

export class User {
  id: number = 0;
  username: string = '';
  nickname: string = '';
  avatar: string = '';
  role: number = 0;
  identity: string = '';
  status: number = 1;
  phone: string = '';
}

export class Knowledge {
  id: number = 0;
  title: string = '';
  summary: string = '';
  content: string = '';
  coverImage: string = '';
  categoryId: number = 0;
  categoryName: string = '';
  publisherId: number = 0;
  publisherName: string = '';
  status: number = 0;
  viewCount: number = 0;
  createdAt: string = '';
}

export class Category {
  id: number = 0;
  name: string = '';
  icon: string = '';
  sortOrder: number = 0;
}

export class EmergencyPhone {
  id: number = 0;
  name: string = '';
  phone: string = '';
  icon: string = '';
}

export class PageResult<T> {
  records: T[] = [];
  total: number = 0;
  size: number = 10;
  current: number = 1;
  pages: number = 0;
}

export class ApiResult<T> {
  code: number = 0;
  message: string = '';
  data: T | null = null;
}
