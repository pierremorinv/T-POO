export const getWorkingTimes = async (userId) => {
  try {
    const response = await fetch(`http://localhost:4000/api/workingtime/${userId}`)
    if (!response.ok) {
      throw new Error('Network response was not ok')
    }
    const data = await response.json()
    return data.data // Retourner les données récupérées
  } catch (error) {
    console.error('There was a problem with the fetch operation:', error)
    throw error
  }
}
