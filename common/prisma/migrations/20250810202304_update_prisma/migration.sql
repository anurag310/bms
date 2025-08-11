/*
  Warnings:

  - You are about to drop the column `createdAt` on the `otp` table. All the data in the column will be lost.
  - You are about to drop the column `expiresAt` on the `otp` table. All the data in the column will be lost.
  - The `status` column on the `seat_availability` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - You are about to drop the column `createdAt` on the `token` table. All the data in the column will be lost.
  - You are about to drop the column `expiresAt` on the `token` table. All the data in the column will be lost.
  - The `status` column on the `trip` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - A unique constraint covering the columns `[token]` on the table `token` will be added. If there are existing duplicate values, this will fail.
  - Changed the type of `status` on the `booking` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Added the required column `expires_at` to the `otp` table without a default value. This is not possible if the table is not empty.
  - Changed the type of `type` on the `otp` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Added the required column `expires_at` to the `token` table without a default value. This is not possible if the table is not empty.
  - Changed the type of `type` on the `token` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.

*/
-- CreateEnum
CREATE TYPE "public"."trip_status" AS ENUM ('SCHEDULED', 'COMPLETED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "public"."seat_status" AS ENUM ('AVAILABLE', 'BOOKED', 'HELD');

-- CreateEnum
CREATE TYPE "public"."booking_status" AS ENUM ('CONFIRMED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "public"."otp_type" AS ENUM ('VERIFY_EMAIL', 'RESET_PASSWORD');

-- CreateEnum
CREATE TYPE "public"."token_type" AS ENUM ('REFRESH_TOKEN', 'RESET_TOKEN', 'ACCESS_TOKEN');

-- DropForeignKey
ALTER TABLE "public"."driver" DROP CONSTRAINT "driver_user_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."user_role" DROP CONSTRAINT "user_role_role_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."user_role" DROP CONSTRAINT "user_role_user_id_fkey";

-- AlterTable
ALTER TABLE "public"."booking" DROP COLUMN "status",
ADD COLUMN     "status" "public"."booking_status" NOT NULL;

-- AlterTable
ALTER TABLE "public"."otp" DROP COLUMN "createdAt",
DROP COLUMN "expiresAt",
ADD COLUMN     "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
ADD COLUMN     "expires_at" TIMESTAMP(3) NOT NULL,
DROP COLUMN "type",
ADD COLUMN     "type" "public"."otp_type" NOT NULL;

-- AlterTable
ALTER TABLE "public"."seat_availability" DROP COLUMN "status",
ADD COLUMN     "status" "public"."seat_status" NOT NULL DEFAULT 'AVAILABLE';

-- AlterTable
ALTER TABLE "public"."token" DROP COLUMN "createdAt",
DROP COLUMN "expiresAt",
ADD COLUMN     "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
ADD COLUMN     "expires_at" TIMESTAMP(3) NOT NULL,
DROP COLUMN "type",
ADD COLUMN     "type" "public"."token_type" NOT NULL;

-- AlterTable
ALTER TABLE "public"."trip" DROP COLUMN "status",
ADD COLUMN     "status" "public"."trip_status" NOT NULL DEFAULT 'SCHEDULED';

-- DropEnum
DROP TYPE "public"."OtpType";

-- DropEnum
DROP TYPE "public"."TokenType";

-- CreateIndex
CREATE INDEX "otp_email_type_idx" ON "public"."otp"("email", "type");

-- CreateIndex
CREATE UNIQUE INDEX "token_token_key" ON "public"."token"("token");

-- CreateIndex
CREATE INDEX "token_user_id_type_idx" ON "public"."token"("user_id", "type");

-- AddForeignKey
ALTER TABLE "public"."user_role" ADD CONSTRAINT "user_role_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."user"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."user_role" ADD CONSTRAINT "user_role_role_id_fkey" FOREIGN KEY ("role_id") REFERENCES "public"."role"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."driver" ADD CONSTRAINT "driver_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."user"("id") ON DELETE CASCADE ON UPDATE CASCADE;
