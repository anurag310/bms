import { Request, Response } from 'express';

import httpStatus from 'http-status';
import bookingServices from '../services/bookingServices';
const { searchTrips: searchTripService } = bookingServices;
export const searchTrips = async (req: Request, res: Response) => {
    const { source, destination, date } = req.body;

    const trips = await bookingServices.searchTrips(
      String(source),
      String(destination),
      String(date)
    );

    res.status(httpStatus.OK).json(trips);
};