import { prisma } from "@bms/common/src/prisma/client";
import { config } from "@bms/common/src/config";
interface CustomNodeJsGlobal  {
    prisma: typeof prisma;
}

declare const global: CustomNodeJsGlobal;

if (config.env === "development") {
    if (!global.prisma) {
        global.prisma = prisma;
    }
}

export default prisma;