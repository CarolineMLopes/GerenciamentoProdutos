using MySql.Data.MySqlClient;
using System;
using System.Configuration;
using System.Windows.Forms;

namespace GerenciamentoProdutos
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();
        }

        private void tabPage2_Click(object sender, EventArgs e)
        {

        }

        private void btnInserir_Click(object sender, EventArgs e)
        {
            string conn = ConfigurationManager.ConnectionStrings["MySQLConnectionString"].ToString();
            MySqlConnection conexao = new MySqlConnection(conn);
            try
            {
                conexao.Open();
                MessageBox.Show("Conexão foi criada.");
                MySqlCommand comando = new MySqlCommand();
                comando = conexao.CreateCommand();
                comando.CommandText = "INSERT INTO produtos (idProdutos, Nome, CustoUnitario, DataCompra, Imagem, Quantidade) " +
                      "VALUES (@idProdutos, @Nome, @CustoUnitario, @DataCompra, @Imagem, @Quantidade)";
                comando.Parameters.AddWithValue("@idProdutos", txtIdProduto.Text.Trim());
                comando.Parameters.AddWithValue("@Nome", txtNome.Text.Trim());
                comando.Parameters.AddWithValue("@CustoUnitario", txtCusto.Text.Trim());
                comando.Parameters.AddWithValue("@DataCompra", txtData.Text.Trim());
                comando.Parameters.AddWithValue("@Imagem", txtImagem.Text.Trim());
                comando.Parameters.AddWithValue("@Quantidade", txtQuantidade.Text.Trim());
                int valorRetorno = comando.ExecuteNonQuery();
                if (valorRetorno < 1)
                    MessageBox.Show("Erro ao inserir");
                else
                    MessageBox.Show("Inserido com sucesso");
            }
            catch (MySqlException msqle)
            {
                MessageBox.Show("Erro de acesso ao MySQL: " + msqle.Message, "Erro");
            }
            finally
            {
                conexao.Close();
            }
        }

        private void btnExcluir_Click(object sender, EventArgs e)
        {
            string conn = ConfigurationManager.ConnectionStrings["MySQLConnectionString"].ToString();
            MySqlConnection conexao = new MySqlConnection(conn);
            try
            {
                conexao.Open();
                MySqlCommand comando = new MySqlCommand();
                comando = conexao.CreateCommand();
                comando.CommandText = "DELETE FROM produtos WHERE idProdutos = @IdProdutos";
                comando.Parameters.AddWithValue("@IdProdutos", txtIdProduto.Text.Trim());
                int resultado = comando.ExecuteNonQuery();
                
                if (resultado > 0)
                    MessageBox.Show("Excluído com sucesso");
                else
                    MessageBox.Show("Produto não encontrado");
            }
            catch (MySqlException msqle)
            {
                MessageBox.Show("Erro de acesso ao MySQL: " + msqle.Message, "Erro");
            }
            finally
            {
                conexao.Close();
            }
        }

        private void btnAlterar_Click(object sender, EventArgs e)
        {
            string conn = ConfigurationManager.ConnectionStrings["MySQLConnectionString"].ToString();
            MySqlConnection conexao = new MySqlConnection(conn);
            try
            {
                conexao.Open();
                MessageBox.Show("Conexão foi criada.");
                MySqlCommand comando = new MySqlCommand();
                comando = conexao.CreateCommand();
                comando.CommandText = "UPDATE produtos SET Nome=@Nome, CustoUnitario=@CustoUnitario, DataCompra=@DataCompra, Imagem=@Imagem, Quantidade=@Quantidade WHERE idProdutos=@idProdutos";
                comando.Parameters.AddWithValue("@idProdutos", txtIdProduto.Text.Trim());
                comando.Parameters.AddWithValue("@Nome", txtNome.Text.Trim());
                comando.Parameters.AddWithValue("@CustoUnitario", txtCusto.Text.Trim());
                comando.Parameters.AddWithValue("@DataCompra", txtData.Text.Trim());
                comando.Parameters.AddWithValue("@Imagem", txtImagem.Text.Trim());
                comando.Parameters.AddWithValue("@Quantidade", txtQuantidade.Text.Trim());
                int valorRetorno = comando.ExecuteNonQuery();
                if (valorRetorno < 1)
                    MessageBox.Show("Erro ao atualizar");
                else
                    MessageBox.Show("Atualizado com sucesso");
            }
            catch (MySqlException msqle)
            {
                MessageBox.Show("Erro de acesso ao MySQL: " + msqle.Message, "Erro");
            }
            finally
            {
                conexao.Close();
            }
        }

        private void btnConsultar_Click(object sender, EventArgs e)
        {
            string connString = ConfigurationManager.ConnectionStrings["MySQLConnectionString"].ToString();
            MySqlConnection conexao = new MySqlConnection(connString);

            try
            {
                conexao.Open();

                string sql = "SELECT Nome, CustoUnitario, DataCompra, Imagem, Quantidade FROM produtos WHERE idProdutos = @IdProdutos";
                MySqlCommand comando = new MySqlCommand(sql, conexao);
                comando.Parameters.AddWithValue("@IdProdutos", txtPesqId.Text.Trim());

                MySqlDataReader dr = comando.ExecuteReader();

                if (dr.Read()) 
                {
                    string info = $"Nome: {dr["Nome"]}\r\n" +
                                  $"Custo: R$ {dr["CustoUnitario"]}\r\n" +
                                  $"Data da Compra: {dr["DataCompra"]}\r\n" +
                                  $"Quantidade: {dr["Quantidade"]}";
                    txtSobre.Text = info;
                    string urlImagem = dr["Imagem"].ToString();

                    if (!string.IsNullOrEmpty(urlImagem))
                    {
                        picImagem.ImageLocation = urlImagem;
                        picImagem.SizeMode = PictureBoxSizeMode.Zoom;
                    }
                }
                else
                {
                    MessageBox.Show("Produto não encontrado!");
                    txtSobre.Clear();
                    picImagem.Image = null;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Erro ao consultar: " + ex.Message);
            }
            finally
            {
                conexao.Close();
            }
        }

        private void btnLimpar_Click(object sender, EventArgs e)
        {
            txtIdProduto.Clear();
            txtNome.Clear();
            txtCusto.Clear();
            txtData.Clear();
            txtImagem.Clear();
            txtQuantidade.Clear();
        }

        private void btnPesqLimpar_Click(object sender, EventArgs e)
        {
            txtPesqId.Clear();
            txtPesqNome.Clear();
            txtSobre.Clear();
            picImagem.Image = null;
        }
    }
}
