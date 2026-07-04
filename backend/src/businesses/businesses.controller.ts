import { Controller, Get, Post, Patch, Body, Param, Query, UseGuards, Request } from '@nestjs/common';
import { BusinessesService } from './businesses.service';
import { CreateBusinessDto } from './dto/create-business.dto';
import { JwtGuard } from '../auth/jwt.guard';

@Controller('businesses')
export class BusinessesController {
  constructor(private businessesService: BusinessesService) {}

  @Get()
  findAll(
    @Query('category') category?: string,
    @Query('search') search?: string,
    @Query('featured') featured?: string,
    @Query('limit') limit?: string,
    @Query('offset') offset?: string,
  ) {
    return this.businessesService.findAll({
      category,
      search,
      featured: featured === 'true',
      limit: limit ? parseInt(limit) : 20,
      offset: offset ? parseInt(offset) : 0,
    });
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.businessesService.findOne(id);
  }

  @Post()
  @UseGuards(JwtGuard)
  create(@Body() dto: CreateBusinessDto, @Request() req: any) {
    return this.businessesService.create(req.user.id, dto);
  }

  @Patch(':id')
  @UseGuards(JwtGuard)
  update(
    @Param('id') id: string,
    @Body() dto: Partial<CreateBusinessDto>,
    @Request() req: any,
  ) {
    return this.businessesService.update(id, req.user.id, dto);
  }
}