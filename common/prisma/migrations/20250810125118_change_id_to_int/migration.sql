/*
  Warnings:

  - The primary key for the `booking` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `booking` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `bus` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `bus` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `driver` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `driver` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `assigned_bus_id` column on the `driver` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `payment` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `payment` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `role` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `role` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `route` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `route` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `seat` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `seat` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `seat_availability` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `seat_availability` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `trip` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `trip` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `user` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `user` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `user_role` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `user_role` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - Changed the type of `user_id` on the `booking` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `trip_id` on the `booking` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `seat_avail_id` on the `booking` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `user_id` on the `driver` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `booking_id` on the `payment` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `trip_id` on the `seat_availability` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `seat_id` on the `seat_availability` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `bus_id` on the `trip` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `route_id` on the `trip` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `user_id` on the `user_role` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `role_id` on the `user_role` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.

*/
-- DropForeignKey
ALTER TABLE "public"."booking" DROP CONSTRAINT "booking_seat_avail_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."booking" DROP CONSTRAINT "booking_trip_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."booking" DROP CONSTRAINT "booking_user_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."driver" DROP CONSTRAINT "driver_assigned_bus_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."driver" DROP CONSTRAINT "driver_user_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."payment" DROP CONSTRAINT "payment_booking_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."seat_availability" DROP CONSTRAINT "seat_availability_seat_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."seat_availability" DROP CONSTRAINT "seat_availability_trip_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."trip" DROP CONSTRAINT "trip_bus_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."trip" DROP CONSTRAINT "trip_route_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."user_role" DROP CONSTRAINT "user_role_role_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."user_role" DROP CONSTRAINT "user_role_user_id_fkey";

-- AlterTable
ALTER TABLE "public"."booking" DROP CONSTRAINT "booking_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
DROP COLUMN "user_id",
ADD COLUMN     "user_id" INTEGER NOT NULL,
DROP COLUMN "trip_id",
ADD COLUMN     "trip_id" INTEGER NOT NULL,
DROP COLUMN "seat_avail_id",
ADD COLUMN     "seat_avail_id" INTEGER NOT NULL,
ADD CONSTRAINT "booking_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "public"."bus" DROP CONSTRAINT "bus_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "bus_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "public"."driver" DROP CONSTRAINT "driver_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
DROP COLUMN "user_id",
ADD COLUMN     "user_id" INTEGER NOT NULL,
DROP COLUMN "assigned_bus_id",
ADD COLUMN     "assigned_bus_id" INTEGER,
ADD CONSTRAINT "driver_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "public"."payment" DROP CONSTRAINT "payment_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
DROP COLUMN "booking_id",
ADD COLUMN     "booking_id" INTEGER NOT NULL,
ADD CONSTRAINT "payment_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "public"."role" DROP CONSTRAINT "role_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "role_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "public"."route" DROP CONSTRAINT "route_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "route_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "public"."seat" DROP CONSTRAINT "seat_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "seat_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "public"."seat_availability" DROP CONSTRAINT "seat_availability_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
DROP COLUMN "trip_id",
ADD COLUMN     "trip_id" INTEGER NOT NULL,
DROP COLUMN "seat_id",
ADD COLUMN     "seat_id" INTEGER NOT NULL,
ADD CONSTRAINT "seat_availability_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "public"."trip" DROP CONSTRAINT "trip_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
DROP COLUMN "bus_id",
ADD COLUMN     "bus_id" INTEGER NOT NULL,
DROP COLUMN "route_id",
ADD COLUMN     "route_id" INTEGER NOT NULL,
ADD CONSTRAINT "trip_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "public"."user" DROP CONSTRAINT "user_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
ADD CONSTRAINT "user_pkey" PRIMARY KEY ("id");

-- AlterTable
ALTER TABLE "public"."user_role" DROP CONSTRAINT "user_role_pkey",
DROP COLUMN "id",
ADD COLUMN     "id" SERIAL NOT NULL,
DROP COLUMN "user_id",
ADD COLUMN     "user_id" INTEGER NOT NULL,
DROP COLUMN "role_id",
ADD COLUMN     "role_id" INTEGER NOT NULL,
ADD CONSTRAINT "user_role_pkey" PRIMARY KEY ("id");

-- CreateIndex
CREATE UNIQUE INDEX "booking_seat_avail_id_key" ON "public"."booking"("seat_avail_id");

-- CreateIndex
CREATE UNIQUE INDEX "driver_user_id_key" ON "public"."driver"("user_id");

-- CreateIndex
CREATE UNIQUE INDEX "payment_booking_id_key" ON "public"."payment"("booking_id");

-- AddForeignKey
ALTER TABLE "public"."user_role" ADD CONSTRAINT "user_role_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."user"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."user_role" ADD CONSTRAINT "user_role_role_id_fkey" FOREIGN KEY ("role_id") REFERENCES "public"."role"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."driver" ADD CONSTRAINT "driver_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."user"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."driver" ADD CONSTRAINT "driver_assigned_bus_id_fkey" FOREIGN KEY ("assigned_bus_id") REFERENCES "public"."bus"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."trip" ADD CONSTRAINT "trip_bus_id_fkey" FOREIGN KEY ("bus_id") REFERENCES "public"."bus"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."trip" ADD CONSTRAINT "trip_route_id_fkey" FOREIGN KEY ("route_id") REFERENCES "public"."route"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."seat_availability" ADD CONSTRAINT "seat_availability_trip_id_fkey" FOREIGN KEY ("trip_id") REFERENCES "public"."trip"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."seat_availability" ADD CONSTRAINT "seat_availability_seat_id_fkey" FOREIGN KEY ("seat_id") REFERENCES "public"."seat"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."booking" ADD CONSTRAINT "booking_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."user"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."booking" ADD CONSTRAINT "booking_trip_id_fkey" FOREIGN KEY ("trip_id") REFERENCES "public"."trip"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."booking" ADD CONSTRAINT "booking_seat_avail_id_fkey" FOREIGN KEY ("seat_avail_id") REFERENCES "public"."seat_availability"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."payment" ADD CONSTRAINT "payment_booking_id_fkey" FOREIGN KEY ("booking_id") REFERENCES "public"."booking"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
