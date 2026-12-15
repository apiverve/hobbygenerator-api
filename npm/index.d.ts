declare module '@apiverve/hobbygenerator' {
  export interface hobbygeneratorOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface hobbygeneratorResponse {
    status: string;
    error: string | null;
    data: RandomHobbyGeneratorData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface RandomHobbyGeneratorData {
      category: null | string;
      count:    number | null;
      hobbies:  Hobby[];
  }
  
  interface Hobby {
      id:          null | string;
      name:        null | string;
      category:    null | string;
      description: null | string;
      setting:     null | string;
      cost:        null | string;
      social:      null | string;
      difficulty:  null | string;
  }

  export default class hobbygeneratorWrapper {
    constructor(options: hobbygeneratorOptions);

    execute(callback: (error: any, data: hobbygeneratorResponse | null) => void): Promise<hobbygeneratorResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: hobbygeneratorResponse | null) => void): Promise<hobbygeneratorResponse>;
    execute(query?: Record<string, any>): Promise<hobbygeneratorResponse>;
  }
}
