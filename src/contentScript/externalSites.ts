import { ASSETS } from "../utils/constants";
import { SERVER_URL } from "../utils/server";

export enum ExternalSiteName {
}

export type ExternalSiteData = Readonly<{
  id: number;
  name: string;
  townUrl?: string;
  updateUrl?: string;
  logo: string;
}>;

export const ExternalSite: Readonly<
  Record<ExternalSiteName, ExternalSiteData>
> = {
};
