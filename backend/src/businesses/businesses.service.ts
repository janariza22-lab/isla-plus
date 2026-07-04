import { Injectable, NotFoundException, ForbiddenException } from '@nestjs/common';
import { supabase } from '../common/supabase';
import { CreateBusinessDto } from './dto/create-business.dto';

@Injectable()
export class BusinessesService {

  async findAll(filters: {
    category?: string;
    search?: string;
    featured?: boolean;
    limit?: number;
    offset?: number;
  }) {
    let query = supabase
      .from('businesses')
      .select('*, business_hours(*), business_photos(url, sort_order)')
      .eq('is_active', true)
      .order('is_featured', { ascending: false })
      .order('rating', { ascending: false });

    if (filters.category) query = query.eq('category', filters.category);
    if (filters.featured) query = query.eq('is_featured', true);
    if (filters.search) query = query.ilike('name', `%${filters.search}%`);

    const limit = filters.limit || 20;
    const offset = filters.offset || 0;
    query = query.range(offset, offset + limit - 1);

    const { data, error } = await query;
    if (error) throw new Error(error.message);
    return data;
  }

  async findOne(id: string) {
    const { data, error } = await supabase
      .from('businesses')
      .select('*, business_hours(*), business_photos(*)')
      .eq('id', id)
      .eq('is_active', true)
      .single();

    if (error || !data) throw new NotFoundException('Negocio no encontrado');
    return data;
  }

  async create(userId: string, dto: CreateBusinessDto) {
    const slug = dto.name
      .toLowerCase()
      .replace(/\s+/g, '-')
      .replace(/[^a-z0-9-]/g, '')
      + '-' + Date.now();

    const { data, error } = await supabase
      .from('businesses')
      .insert({
        owner_id: userId,
        name: dto.name,
        slug,
        category: dto.category,
        description: dto.description,
        address: dto.address,
        phone: dto.phone,
        whatsapp: dto.whatsapp,
        email: dto.email,
        instagram: dto.instagram,
      })
      .select()
      .single();

    if (error) throw new Error(error.message);
    return data;
  }

  async update(id: string, userId: string, updates: Partial<CreateBusinessDto>) {
    const { data: biz } = await supabase
      .from('businesses')
      .select('owner_id')
      .eq('id', id)
      .single();

    if (!biz) throw new NotFoundException('Negocio no encontrado');
    if (biz.owner_id !== userId) throw new ForbiddenException('No tienes permiso');

    const { data, error } = await supabase
      .from('businesses')
      .update(updates)
      .eq('id', id)
      .select()
      .single();

    if (error) throw new Error(error.message);
    return data;
  }

  async findMyBusinesses(userId: string) {
    const { data, error } = await supabase
      .from('businesses')
      .select('*, business_hours(*), business_photos(*)')
      .eq('owner_id', userId)
      .order('created_at', { ascending: false });

    if (error) throw new Error(error.message);
    return data;
  }
}