#include <iostream>
#include <fstream>
#include <sstream>
#include <string>
#include <unordered_map>

std::unordered_map<std::string, uint8_t> opcode_map = {
    {"LOAD", 0x01},
    {"ADD", 0x02},
    {"PRINT", 0x03}
};

void convertir_a_binario(const std::string& instruccion, int operando, std::ofstream& archivo_binario) {
    uint8_t opcode = opcode_map[instruccion];
    archivo_binario.put(opcode);  // Poner el código de la instrucción

    // Poner los 3 bytes del operando (puede ser negativo, consideramos un entero de 32 bits)
    archivo_binario.put((operando >> 16) & 0xFF);
    archivo_binario.put((operando >> 8) & 0xFF);
    archivo_binario.put(operando & 0xFF);
}

int main() {
    std::ifstream archivo_ensamblador("codigo.asm");
    std::ofstream archivo_binario("codigo.bin", std::ios::binary);

    std::string linea;
    while (std::getline(archivo_ensamblador, linea)) {
        std::stringstream ss(linea);
        std::string instruccion;
        int operando = 0;
        
        ss >> instruccion;
        if (instruccion == "LOAD" || instruccion == "ADD") {
            ss >> operando;
        }
        
        convertir_a_binario(instruccion, operando, archivo_binario);
    }

    archivo_ensamblador.close();
    archivo_binario.close();

    return 0;
}
