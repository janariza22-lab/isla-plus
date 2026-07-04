import { Injectable, UnauthorizedException, ConflictException } from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';
import { supabase } from '../common/supabase';
import { RegisterDto } from './dto/register.dto';
import { LoginDto } from './dto/login.dto';

@Injectable()
export class AuthService {
  constructor(private jwtService: JwtService) {}

  async register(dto: RegisterDto) {
    const { data: existing } = await supabase
      .from('users')
      .select('id')
      .eq('email', dto.email)
      .single();

    if (existing) throw new ConflictException('El correo ya está registrado');

    const { data: authData, error: authError } = await supabase.auth.signUp({
      email: dto.email,
      password: dto.password,
    });

    if (authError) throw new UnauthorizedException(authError.message);

    const { data: user, error } = await supabase
      .from('users')
      .insert({
        firebase_uid: authData.user!.id,
        email: dto.email,
        first_name: dto.firstName,
        last_name: dto.lastName,
        user_type: dto.userType || 'turista',
      })
      .select()
      .single();

    if (error) throw new Error(error.message);

    const token = this.jwtService.sign({ sub: user.id, email: user.email });
    return { user, token };
  }

  async login(dto: LoginDto) {
    const { data: authData, error } = await supabase.auth.signInWithPassword({
      email: dto.email,
      password: dto.password,
    });

    if (error) throw new UnauthorizedException('Credenciales incorrectas');

    const { data: user } = await supabase
      .from('users')
      .select('*')
      .eq('firebase_uid', authData.user.id)
      .single();

    if (!user) throw new UnauthorizedException('Usuario no encontrado');

    const token = this.jwtService.sign({ sub: user.id, email: user.email });
    return { user, token };
  }
}