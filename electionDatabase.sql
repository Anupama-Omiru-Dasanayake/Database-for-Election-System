CREATE DATABASE electra_uk_db;


CREATE TABLE District (
    districtId VARCHAR(50) PRIMARY KEY,
    districtName VARCHAR(100) NOT NULL,
    province VARCHAR(50),
    totalConstituency INT NOT NULL,
    totalConstituencyInDistrict INT NOT NULL
);

CREATE TABLE PoliticalParty (
    politicalPartyId VARCHAR(50) PRIMARY KEY,
    politicalPartyName VARCHAR(100) NOT NULL,
    partySymbol VARCHAR(100),
    leaderName VARCHAR(100),
    establishDate DATE,
    headquarter VARCHAR(200)
);

CREATE TABLE Election (
    electionId VARCHAR(50) PRIMARY KEY,
    electionName VARCHAR(100) NOT NULL,
    electionYear INT NOT NULL,
    electionType VARCHAR(20) NOT NULL,
    startDate DATE NOT NULL,
    endDate DATE NOT NULL,
    regionCovered VARCHAR(100),
    status VARCHAR(20) NOT NULL,
    registrationId VARCHAR(50)
);

CREATE TABLE Constituency (
    constituencyId VARCHAR(50) PRIMARY KEY,
    constituencyName VARCHAR(100) NOT NULL,
    type VARCHAR(20) NOT NULL,
    district VARCHAR(50),
    province VARCHAR(50),
    border VARCHAR(100),
    numberOfVoter INT NOT NULL,
    activeStatus BOOLEAN NOT NULL,
    districtId VARCHAR(50),
    constituencyResultId VARCHAR(50),
    FOREIGN KEY (districtId) REFERENCES District(districtId)
);

CREATE TABLE ConstituencyComplaint (
    complaintId VARCHAR(50) PRIMARY KEY,
    constituencyId VARCHAR(50) NOT NULL,
    FOREIGN KEY (constituencyId) REFERENCES Constituency(constituencyId)
);

CREATE TABLE PollingDivision (
    pollingDivisionId VARCHAR(50) PRIMARY KEY,
    pollingDivisionName VARCHAR(100) NOT NULL,
    noOfPollingStation INT NOT NULL,
    officerInChargeId VARCHAR(50),
    activeStatus BOOLEAN NOT NULL,
    constituencyId VARCHAR(50),
    FOREIGN KEY (constituencyId) REFERENCES Constituency(constituencyId)
);

CREATE TABLE PollingStation (
    pollingStationId VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    capacity INT NOT NULL,
    mapLocation TEXT,
    openTime TIME NOT NULL,
    closeTime TIME NOT NULL,
    pollingStationType VARCHAR(20) NOT NULL,
    constituencyId VARCHAR(50),
    pollingDivisionId VARCHAR(50),
    resultId VARCHAR(50),
    FOREIGN KEY (constituencyId) REFERENCES Constituency(constituencyId),
    FOREIGN KEY (pollingDivisionId) REFERENCES PollingDivision(pollingDivisionId)
);

CREATE TABLE VerifiedOfficer (
    verifiedOfficerId VARCHAR(50) PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    nic VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE Registration (
    registrationId VARCHAR(50) PRIMARY KEY,
    registrationDate DATE NOT NULL,
    verificationId VARCHAR(50)
);

CREATE TABLE Verification (
    verificationId VARCHAR(50) PRIMARY KEY,
    registrationId VARCHAR(50),
    verificationMethod VARCHAR(50) NOT NULL,
    verificationDate DATE NOT NULL,
    verifiedOfficerId VARCHAR(50),
    verificationResult VARCHAR(20) NOT NULL,
    FOREIGN KEY (registrationId) REFERENCES Registration(registrationId),
    FOREIGN KEY (verifiedOfficerId) REFERENCES VerifiedOfficer(verifiedOfficerId)
);

-- Add foreign key to Registration after Verification is created
ALTER TABLE Registration
ADD FOREIGN KEY (verificationId) REFERENCES Verification(verificationId);

-- Add foreign key to Election after Registration is created
ALTER TABLE Election
ADD FOREIGN KEY (registrationId) REFERENCES Registration(registrationId);

CREATE TABLE DisabilityAssistance (
    assistanceId VARCHAR(50) PRIMARY KEY,
    disabilityType VARCHAR(50) NOT NULL,
    assistanceRequired VARCHAR(100) NOT NULL,
    voterId VARCHAR(50)
);

CREATE TABLE Voter (
    voterId VARCHAR(50) PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    middleName VARCHAR(50),
    familyName VARCHAR(50) NOT NULL,
    idType VARCHAR(20) NOT NULL,
    idNumber VARCHAR(50) NOT NULL UNIQUE,
    dateOfBirth DATE NOT NULL,
    gender CHAR(1) NOT NULL,
    houseId VARCHAR(50),
    road VARCHAR(100),
    city VARCHAR(50),
    voterStatus VARCHAR(20) NOT NULL,
    constituencyId VARCHAR(50),
    registrationId VARCHAR(50),
    assistanceId VARCHAR(50),
    FOREIGN KEY (constituencyId) REFERENCES Constituency(constituencyId),
    FOREIGN KEY (registrationId) REFERENCES Registration(registrationId)
);

-- Add foreign key to Voter after DisabilityAssistance is created
ALTER TABLE Voter
ADD FOREIGN KEY (assistanceId) REFERENCES DisabilityAssistance(assistanceId);

-- Add foreign key to DisabilityAssistance after Voter is created
ALTER TABLE DisabilityAssistance
ADD FOREIGN KEY (voterId) REFERENCES Voter(voterId);

CREATE TABLE VoterMobile (
    voterId VARCHAR(50),
    mobileNumber VARCHAR(15) NOT NULL,
    PRIMARY KEY (voterId, mobileNumber),
    FOREIGN KEY (voterId) REFERENCES Voter(voterId)
);

CREATE TABLE VoterEmail (
    voterId VARCHAR(50),
    email VARCHAR(100) NOT NULL,
    PRIMARY KEY (voterId, email),
    FOREIGN KEY (voterId) REFERENCES Voter(voterId)
);

CREATE TABLE VerifiedOfficerContact (
    verifiedOfficerId VARCHAR(50),
    contactNumber VARCHAR(15) NOT NULL,
    PRIMARY KEY (verifiedOfficerId, contactNumber),
    FOREIGN KEY (verifiedOfficerId) REFERENCES VerifiedOfficer(verifiedOfficerId)
);

CREATE TABLE VerifiedOfficerEmail (
    verifiedOfficerId VARCHAR(50),
    email VARCHAR(100) NOT NULL,
    PRIMARY KEY (verifiedOfficerId, email),
    FOREIGN KEY (verifiedOfficerId) REFERENCES VerifiedOfficer(verifiedOfficerId)
);

CREATE TABLE VoterHistory (
    historyId VARCHAR(50) PRIMARY KEY,
    votingStatus VARCHAR(20) NOT NULL,
    votingDate DATETIME,
    voterId VARCHAR(50),
    electionId VARCHAR(50),
    pollingStationId VARCHAR(50),
    FOREIGN KEY (voterId) REFERENCES Voter(voterId),
    FOREIGN KEY (electionId) REFERENCES Election(electionId),
    FOREIGN KEY (pollingStationId) REFERENCES PollingStation(pollingStationId)
);

CREATE TABLE Complaint (
    complaintId VARCHAR(50) PRIMARY KEY,
    complaintText TEXT NOT NULL,
    date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    response TEXT,
    respondingOfficerId VARCHAR(50),
    voterId VARCHAR(50),
    FOREIGN KEY (respondingOfficerId) REFERENCES VerifiedOfficer(verifiedOfficerId),
    FOREIGN KEY (voterId) REFERENCES Voter(voterId)
);

CREATE TABLE Nomination (
    nominationId VARCHAR(50) PRIMARY KEY,
    nominationDate DATE NOT NULL,
    nominationStatus VARCHAR(20) NOT NULL,
    verifiedUser VARCHAR(50),
    remark VARCHAR(100)
);

CREATE TABLE Candidate (
    candidateId VARCHAR(50) PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    middleName VARCHAR(50),
    familyName VARCHAR(50) NOT NULL,
    idType VARCHAR(20) NOT NULL,
    idNumber VARCHAR(50) NOT NULL UNIQUE,
    dateOfBirth DATE NOT NULL,
    gender CHAR(1) NOT NULL,
    title VARCHAR(50),
    image VARCHAR(200),
    status VARCHAR(20) NOT NULL,
    resultId VARCHAR(50),
    politicalPartyId VARCHAR(50),
    electionId VARCHAR(50),
    constituencyResultId VARCHAR(50),
    nominationId VARCHAR(50),
    FOREIGN KEY (politicalPartyId) REFERENCES PoliticalParty(politicalPartyId),
    FOREIGN KEY (electionId) REFERENCES Election(electionId),
    FOREIGN KEY (nominationId) REFERENCES Nomination(nominationId)
);

CREATE TABLE PoliticalPartyContact (
    politicalPartyId VARCHAR(50),
    contactNumber VARCHAR(15) NOT NULL,
    PRIMARY KEY (politicalPartyId, contactNumber),
    FOREIGN KEY (politicalPartyId) REFERENCES PoliticalParty(politicalPartyId)
);

CREATE TABLE PoliticalPartyEmail (
    politicalPartyId VARCHAR(50),
    email VARCHAR(100) NOT NULL,
    PRIMARY KEY (politicalPartyId, email),
    FOREIGN KEY (politicalPartyId) REFERENCES PoliticalParty(politicalPartyId)
);

CREATE TABLE CandidateAssignment (
    assignmentId VARCHAR(50) PRIMARY KEY,
    assignedDate DATE NOT NULL,
    assignedBy VARCHAR(50) NOT NULL,
    numberOfVoter INT NOT NULL,
    candidateId VARCHAR(50),
    constituencyId VARCHAR(50),
    FOREIGN KEY (candidateId) REFERENCES Candidate(candidateId),
    FOREIGN KEY (constituencyId) REFERENCES Constituency(constituencyId)
);

CREATE TABLE ConstituencyOfficer (
    constituencyOfficerId VARCHAR(50) PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    middleName VARCHAR(50),
    lastName VARCHAR(50) NOT NULL,
    constituencyOfficerRole VARCHAR(50) NOT NULL,
    appointmentDate DATE NOT NULL,
    constituencyId VARCHAR(50),
    FOREIGN KEY (constituencyId) REFERENCES Constituency(constituencyId)
);

CREATE TABLE ConstituencyOfficerContact (
    constituencyOfficerId VARCHAR(50),
    contactNumber VARCHAR(15) NOT NULL,
    PRIMARY KEY (constituencyOfficerId, contactNumber),
    FOREIGN KEY (constituencyOfficerId) REFERENCES ConstituencyOfficer(constituencyOfficerId)
);

CREATE TABLE PollingOfficer (
    pollingOfficerId VARCHAR(50) PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    pollingOfficerNic VARCHAR(20) NOT NULL UNIQUE,
    designation VARCHAR(50) NOT NULL,
    assignedPollingStation VARCHAR(50),
    pollingStationId VARCHAR(50),
    FOREIGN KEY (pollingStationId) REFERENCES PollingStation(pollingStationId)
);

CREATE TABLE PollingOfficerContact (
    pollingOfficerId VARCHAR(50),
    mobileNumber VARCHAR(15) NOT NULL,
    PRIMARY KEY (pollingOfficerId, mobileNumber),
    FOREIGN KEY (pollingOfficerId) REFERENCES PollingOfficer(pollingOfficerId)
);

CREATE TABLE PollingOfficerEmail (
    pollingOfficerId VARCHAR(50),
    email VARCHAR(100) NOT NULL,
    PRIMARY KEY (pollingOfficerId, email),
    FOREIGN KEY (pollingOfficerId) REFERENCES PollingOfficer(pollingOfficerId)
);

CREATE TABLE BallotBox (
    ballotBoxId VARCHAR(50) PRIMARY KEY,
    boxNumber VARCHAR(20) NOT NULL,
    sealedStatus BOOLEAN NOT NULL,
    openingDateTime DATETIME,
    closingDateTime DATETIME,
    deliveryDateTime DATETIME,
    receivedBy VARCHAR(50),
    maximumBallotCount INT NOT NULL,
    pollingStationId VARCHAR(50),
    FOREIGN KEY (pollingStationId) REFERENCES PollingStation(pollingStationId)
);

CREATE TABLE PollingBooth (
    pollingBoothId VARCHAR(50) PRIMARY KEY,
    pollingStationId VARCHAR(50),
    boothNumber VARCHAR(20) NOT NULL,
    boothType VARCHAR(20) NOT NULL,
    FOREIGN KEY (pollingStationId) REFERENCES PollingStation(pollingStationId)
);

CREATE TABLE SecurityPersonnel (
    securityId VARCHAR(50) PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    middleName VARCHAR(50),
    lastName VARCHAR(50) NOT NULL,
    rank VARCHAR(50) NOT NULL,
    shiftTiming VARCHAR(50),
    badgeNumber VARCHAR(20) NOT NULL,
    pollingStationId VARCHAR(50),
    FOREIGN KEY (pollingStationId) REFERENCES PollingStation(pollingStationId)
);

CREATE TABLE SecurityPersonnelPhoneNumber (
    securityId VARCHAR(50),
    phoneNumber VARCHAR(15) NOT NULL,
    PRIMARY KEY (securityId, phoneNumber),
    FOREIGN KEY (securityId) REFERENCES SecurityPersonnel(securityId)
);

CREATE TABLE ElectionLaw (
    electionLawId VARCHAR(50) PRIMARY KEY,
    lawTitle VARCHAR(50) NOT NULL,
    description VARCHAR(100),
    enactmentDate DATE,
    lawCategory VARCHAR(50),
    -- take as 'A' as active and 'I' as Inactive
    activeStatus CHAR(1) NOT NULL
);

CREATE TABLE ComplianceCase (
    caseId VARCHAR(50) PRIMARY KEY,
    caseTitle VARCHAR(100) NOT NULL,
    reportedDate DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    electionLawId VARCHAR(50),
    electionId VARCHAR(50),
    investigatorId VARCHAR(50),
    reportedUserId VARCHAR(50),
    severityLevel VARCHAR(20),
    FOREIGN KEY (electionLawId) REFERENCES ElectionLaw(electionLawId),
    FOREIGN KEY (electionId) REFERENCES Election(electionId),
    FOREIGN KEY (reportedUserId) REFERENCES Voter(voterId)
);

CREATE TABLE Investigator (
    investigatorId VARCHAR(50) PRIMARY KEY,
    fullName VARCHAR(100) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    nic VARCHAR(20) NOT NULL UNIQUE,
    role VARCHAR(50) NOT NULL
);

CREATE TABLE InvestigatorContact (
    investigatorId VARCHAR(50),
    contactNumber VARCHAR(15) NOT NULL,
    PRIMARY KEY (investigatorId, contactNumber),
    FOREIGN KEY (investigatorId) REFERENCES Investigator(investigatorId)
);

CREATE TABLE InvestigatorEmail (
    investigatorId VARCHAR(50),
    email VARCHAR(100) NOT NULL,
    PRIMARY KEY (investigatorId, email),
    FOREIGN KEY (investigatorId) REFERENCES Investigator(investigatorId)
);

CREATE TABLE ComplianceCaseInvestigator (
    caseId VARCHAR(50),
    investigatorId VARCHAR(50),
    PRIMARY KEY (caseId, investigatorId),
    FOREIGN KEY (caseId) REFERENCES ComplianceCase(caseId),
    FOREIGN KEY (investigatorId) REFERENCES Investigator(investigatorId)
);

CREATE TABLE Committee (
    committeeId VARCHAR(50) PRIMARY KEY,
    committeeName VARCHAR(100) NOT NULL,
    formationDate DATE NOT NULL,
    chairperson VARCHAR(100),
    purpose VARCHAR(100),
    status VARCHAR(20) NOT NULL,
    caseId VARCHAR(50),
    FOREIGN KEY (caseId) REFERENCES ComplianceCase(caseId)
);

CREATE TABLE CommitteeMember (
    memberId VARCHAR(50) PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    designation VARCHAR(50),
    committeeId VARCHAR(50),
    FOREIGN KEY (committeeId) REFERENCES Committee(committeeId)
);

CREATE TABLE CommitteeMemberEmail (
    memberId VARCHAR(50),
    email VARCHAR(100) NOT NULL,
    PRIMARY KEY (memberId, email),
    FOREIGN KEY (memberId) REFERENCES CommitteeMember(memberId)
);

CREATE TABLE CommitteeMemberContact (
    memberId VARCHAR(50),
    contactNumber VARCHAR(15) NOT NULL,
    PRIMARY KEY (memberId, contactNumber),
    FOREIGN KEY (memberId) REFERENCES CommitteeMember(memberId)
);

CREATE TABLE CountingCenter (
    countingCenterId VARCHAR(50) PRIMARY KEY,
    centerName VARCHAR(100) NOT NULL,
    districtId VARCHAR(50),
    location VARCHAR(200),
    countingOfficerId VARCHAR(50),
    FOREIGN KEY (districtId) REFERENCES District(districtId),
    FOREIGN KEY (countingOfficerId) REFERENCES VerifiedOfficer(verifiedOfficerId)
);

CREATE TABLE CountingSession (
    countingSessionId VARCHAR(50) PRIMARY KEY,
    startDate DATE NOT NULL,
    startTime TIME NOT NULL,
    endDate DATE NOT NULL,
    endTime TIME,
    status_ VARCHAR(20) NOT NULL,
    electionId VARCHAR(50),
    countingCenterId VARCHAR(50),
    observerId VARCHAR(50),
    FOREIGN KEY (electionId) REFERENCES Election(electionId),
    FOREIGN KEY (countingCenterId) REFERENCES CountingCenter(countingCenterId)
);

CREATE TABLE Role (
    roleId VARCHAR(50) PRIMARY KEY,
    roleDescription VARCHAR(200) NOT NULL
);

CREATE TABLE Observer (
    observerId VARCHAR(50) PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    entryTimeStamp TIME NOT NULL,
    roleId VARCHAR(50),
    countingSessionId VARCHAR(50),
    FOREIGN KEY (roleId) REFERENCES Role(roleId),
    FOREIGN KEY (countingSessionId) REFERENCES CountingSession(countingSessionId)
);

CREATE TABLE ObserverEmail (
    observerId VARCHAR(50),
    email VARCHAR(100) NOT NULL,
    PRIMARY KEY (observerId, email),
    FOREIGN KEY (observerId) REFERENCES Observer(observerId)
);

CREATE TABLE ObserverContactNumber (
    observerId VARCHAR(50),
    contactNumber VARCHAR(15) NOT NULL,
    PRIMARY KEY (observerId, contactNumber),
    FOREIGN KEY (observerId) REFERENCES Observer(observerId)
);

CREATE TABLE Ballot (
    ballotId VARCHAR(50) PRIMARY KEY,
    validity BOOLEAN NOT NULL,
    spoiledReason VARCHAR(200),
    scannedAt TIME,
    voteMarking VARCHAR(50),
    pollingStationId VARCHAR(50),
    ballotBoxId VARCHAR(50),
    FOREIGN KEY (pollingStationId) REFERENCES PollingStation(pollingStationId),
    FOREIGN KEY (ballotBoxId) REFERENCES BallotBox(ballotBoxId)
);

CREATE TABLE ConstituencyResult (
    constituencyResultId VARCHAR(50) PRIMARY KEY,
    totalVote INT NOT NULL,
    rank INT,
    constituencyId VARCHAR(50),
    candidateId VARCHAR(50),
    FOREIGN KEY (constituencyId) REFERENCES Constituency(constituencyId),
    FOREIGN KEY (candidateId) REFERENCES Candidate(candidateId)
);

CREATE TABLE pollingStationResults (
    resultId VARCHAR(50) PRIMARY KEY,
    voteCount INT NOT NULL,
    resultTimeStamp TIMESTAMP NOT NULL,
    pollingStationId VARCHAR(50),
    candidateId VARCHAR(50),
    FOREIGN KEY (pollingStationId) REFERENCES PollingStation(pollingStationId),
    FOREIGN KEY (candidateId) REFERENCES Candidate(candidateId)
);

CREATE TABLE TallySheet (
    tallySheetId VARCHAR(50) PRIMARY KEY,
    voteCount INT NOT NULL,
    enteredBy VARCHAR(50),
    verifiedBy VARCHAR(50),
    entryTimeStamp TIMESTAMP NOT NULL,
    candidateId VARCHAR(50),
    resultId VARCHAR(50),
    FOREIGN KEY (candidateId) REFERENCES Candidate(candidateId),
    FOREIGN KEY (resultId) REFERENCES pollingStationResults(resultId)
);

CREATE TABLE TallySheetCountingSession (
    tallySheetId VARCHAR(50),
    countingSessionId VARCHAR(50),
    PRIMARY KEY (tallySheetId, countingSessionId),
    FOREIGN KEY (tallySheetId) REFERENCES TallySheet(tallySheetId),
    FOREIGN KEY (countingSessionId) REFERENCES CountingSession(countingSessionId)
);

CREATE TABLE Dispute (
    disputeId VARCHAR(50) PRIMARY KEY,
    countingSessionId VARCHAR(50),
    raisedBy VARCHAR(50) NOT NULL,
    timestamp_ TIMESTAMP NOT NULL,
    description VARCHAR(200) NOT NULL,
    countingOfficerId VARCHAR(50),
    observerId VARCHAR(50),
    FOREIGN KEY (countingSessionId) REFERENCES CountingSession(countingSessionId),
    FOREIGN KEY (countingOfficerId) REFERENCES VerifiedOfficer(verifiedOfficerId),
    FOREIGN KEY (observerId) REFERENCES Observer(observerId)
);

-- Add foreign keys to tables with circular dependencies
ALTER TABLE Constituency
ADD FOREIGN KEY (constituencyResultId) REFERENCES ConstituencyResult(constituencyResultId);

ALTER TABLE PollingStation
ADD FOREIGN KEY (resultId) REFERENCES pollingStationResults(resultId);

ALTER TABLE Candidate
ADD FOREIGN KEY (resultId) REFERENCES pollingStationResults(resultId),
ADD FOREIGN KEY (constituencyResultId) REFERENCES ConstituencyResult(constituencyResultId);

ALTER TABLE CountingSession
ADD FOREIGN KEY (observerId) REFERENCES Observer(observerId);