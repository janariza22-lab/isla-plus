import { IsString, IsEnum, IsOptional, IsEmail } from 'class-validator';

export class CreateBusinessDto {
  @IsString()
  name: string;

  @IsEnum(['restaurante','hotel','tour','tienda','farmacia','supermercado','ferreteria','servicio','transporte','entretenimiento','otro'])
  category: string;

  @IsString()
  @IsOptional()
  description?: string;

  @IsString()
  @IsOptional()
  address?: string;

  @IsString()
  @IsOptional()
  phone?: string;

  @IsString()
  @IsOptional()
  whatsapp?: string;

  @IsEmail()
  @IsOptional()
  email?: string;

  @IsString()
  @IsOptional()
  instagram?: string;

  @IsString()
  @IsOptional()
  website?: string;
}