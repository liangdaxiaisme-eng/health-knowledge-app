/**
 * 网络请求工具类 - ArkTS 兼容版本
 */
import { http } from '@kit.NetworkKit';
import { ApiResult } from '../models/Models';

const BASE_URL = 'http://localhost:8080';

let globalToken: string = '';

export function setToken(token: string): void {
  globalToken = token;
}

export function getToken(): string {
  return globalToken;
}

export async function httpRequest<T>(
  method: string,
  path: string,
  params?: Map<string, string>,
  body?: object
): Promise<ApiResult<T>> {
  let url: string = BASE_URL + path;

  // 拼接查询参数
  if (params !== undefined && params.size > 0) {
    const parts: string[] = [];
    params.forEach((value: string, key: string) => {
      if (value !== undefined && value !== null && value !== '') {
        parts.push(key + '=' + encodeURIComponent(value));
      }
    });
    if (parts.length > 0) {
      url += '?' + parts.join('&');
    }
  }

  const httpRequestObj = http.createHttp();

  try {
    const headerObj: Record<string, string> = {
      'Content-Type': 'application/json'
    };
    if (globalToken !== '') {
      headerObj['Authorization'] = 'Bearer ' + globalToken;
    }

    let extraData: string = '';
    if (body !== undefined) {
      extraData = JSON.stringify(body);
    }

    const response = await httpRequestObj.request(url, {
      method: method === 'GET' ? http.RequestMethod.GET :
        method === 'POST' ? http.RequestMethod.POST :
          method === 'PUT' ? http.RequestMethod.PUT :
            http.RequestMethod.DELETE,
      header: headerObj,
      extraData: extraData !== '' ? extraData : undefined,
      connectTimeout: 10000,
      readTimeout: 10000
    });

    httpRequestObj.destroy();

    if (response.responseCode === 200) {
      const result: ApiResult<T> = JSON.parse(response.result as string) as ApiResult<T>;
      return result;
    } else {
      return { code: response.responseCode, message: '请求失败: ' + response.responseCode, data: null };
    }
  } catch (error) {
    httpRequestObj.destroy();
    console.error('请求失败:', error);
    return { code: -1, message: '网络请求失败', data: null };
  }
}

export async function httpGet<T>(path: string, params?: Map<string, string>): Promise<ApiResult<T>> {
  return httpRequest<T>('GET', path, params);
}

export async function httpPost<T>(path: string, body?: object): Promise<ApiResult<T>> {
  return httpRequest<T>('POST', path, undefined, body);
}

export async function httpPut<T>(path: string, params?: Map<string, string>, body?: object): Promise<ApiResult<T>> {
  return httpRequest<T>('PUT', path, params, body);
}

export async function httpDelete<T>(path: string): Promise<ApiResult<T>> {
  return httpRequest<T>('DELETE', path);
}
