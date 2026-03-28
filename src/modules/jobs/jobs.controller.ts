import { Controller, Get, Post, Body } from '@nestjs/common';

@Controller('jobs')
export class JobsController {
  @Get()
  findAll() {
    return [];
  }

  @Post()
  create(@Body() body: any) {
    return { message: 'Job created', body };
  }
}
