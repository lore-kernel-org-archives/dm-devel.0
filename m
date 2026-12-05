Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796451696;
	b=NHY22aoF+5waARqxPOSpC/dMtP0HFbka5X5Q5Fp6OJvNezVQ1nhZHS+XDacjXERqmIyZ
	 64rSwY0Ah9IB+pX3n/Q7DmGFJUIaP1S/7q7S005foRhgDEsDZU8Xl7pHEKxf4T74Loqnj
	 jOdAtUl90S52AY149DUeLFfzXfPKq8xIIIPZBl+4cJoisXlSkTc5Lvd4DtPV7XHs6HgJ6
	 CqthfX5kN6xVb11+SCeoEg1bZx9mh0VhUWOuKptsWKhmFp0NFRe1KVjB9NoobjTG4vyq5
	 ZZzAnz/nbcFbY+l4gnCrv4tgGjhoU95jIObkdHM/Q+2eVkP1x3lELxcLJ9efEU6ZlkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796451696;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4ed6zBiOWOo64sh4uDOqxB3Kl7KSPMcrjj9MJ/9yKEo=;
	b=MgrfUJL/dsw87cnNfrO7uKxmxPawBGVv4G5inUqXihS7U6TWhZTy+LvzoG/qnHbofNNX
	 a/lETh/0/MfOUdCfNzO/3Ylc6zVi/+Lx+jTpYR67T0D9HCyUIdFgrfRkxV7ZePQFWBkBk
	 2uxDR/yS8vW57xQv+rR3sDchPJimjDcUPpevxHqONmDRqaEaTkIBGWf7PWVjIbGEfHNmg
	 B0etlgZd/teEYRQfebwzd4Ur85HMMe6EX/eGLrdl9Kem7zD/WOKnkVDcWWJeMxlYyaWL8
	 RADTe2GzFOOCzixLUSRNRxkqV0FGpaCsUZq5hnig7GtnuxaxXTeWuV95b/992flpQgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=JLs3n2T+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.32
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azolkn19011032.outbound.protection.outlook.com [52.103.12.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B64606A330
	for <dm-devel@lists.linux.dev>; Sat,  5 Dec 2026 06:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B64606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=JLs3n2T+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wIP7s25XNuog1ucKKh0i2uVmqW5Yd3aqkH7vU8eh8t8Omz7/BqCdl4/l/PjqwB7aCdV3sXy3C0AOf92guBtUGhhr4ZEvC9SDkALpUQHxuWFCzIVS4wYcXNwPUJ2WautcJwc7UQhbhiJvYaUw3MZpC77S7ug2YUNsgQP9vn4odlbQy99JdXiZPjxmwNoHIuy9QoUK2hjrz24kJqhQktUK+chLTXo4/uXTUg9S3+0R/3XOTM5aZKhulMFU8P6IsmSpKjonoc4rWvSgF5GkVn7G5rmsBpvJGL7W6OjMsrTMrHjG7NcpcHpNHsm00kMhq2zO77HhqblOqBTGuG87mSKyjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=4ed6zBiOWOo64sh4uDOqxB3Kl7KSPMcrjj9MJ/9yKEo=;
 b=jx3c4aAk1p0bHowC/sq8IUpiBG7Gj0/Q7fRvO3mMHO+jbN1fiaJoR6ks275/FOrYTn8P8KEYoM17KXTUyJrwCSlSv27tvMHA/QgKzdAPKGKKycaWY3YWeB9D7OQVbg3M1DJhB8kxaEfELRwaOIrrRx+sYoY0K3KBcrfI35VOv6cYCN8lVjvcbL72R28ruZW44+ajz/izTDsd7qHR8/1sRwYLcDdYSxDZ3dRrHNGKS+mlg5oKcVhq0RjQ8+EfOajFIuunEAJFQSr3KTi6mg2aCkayHgQHNp5FrMWeQPNrRl0dIj2jy3iabCghLGX5RfsOIIWa2DHp7rwcIY83qOy20Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4ed6zBiOWOo64sh4uDOqxB3Kl7KSPMcrjj9MJ/9yKEo=;
 b=JLs3n2T+MKqCMb43RudsX4eKh3DN85FHiFgN7ev05tWM5DlnVMtL3/XmqMgFPg1t32/mrTAGpEAQ0s8ZnY6M3wxnCrq1NeavLqtTm1Euh/l+kMlzZow8l7i05l9Fv1/3iB1acX2tQZzZWKMCPRi2cgQ+ZjbYwAJEgvjcndSQKc2G1U4AZnzXm+Y8rRywb30Aea7L3LDIYe0ChN3BvHBDYsPNv1MWPU1x0Fo9Bvxx/EouNFgtUjoL9L3XwKyQ6ylscyT3poUx6Ezc/O61381zuOgelnpLSl1EEFJ7bAEcXFTfcMY6j857KZh7KtvQZZi6AnAICkPexLtPw5m/gK5NQA==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by DS0PR05MB11002.namprd05.prod.outlook.com (2603:10b6:8:204::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sat, 5 Dec
 2026 06:21:33 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.010; Sat, 5 Dec 2026
 06:21:33 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Damien Le Moal <dlemoal@kernel.org>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Hannes
 Reinecke <hare@suse.de>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH v2 3/3] dm zoned: handle labels that are not
 NUL-terminated
Thread-Topic: [PATCH v2 3/3] dm zoned: handle labels that are not
 NUL-terminated
Thread-Index: AQHdgwUcVPUK6fkOTkauBm2QfOucgA==
Date: Sat, 5 Dec 2026 06:21:33 +0000
Message-ID: <20261205062130.2080494-1-x-professor@outlook.com>
References: <20261203090240.1180833-1-x-professor@outlook.com>
 <20261203090306.1181043-1-x-professor@outlook.com>
 <68eb8bee-1ab7-483d-a589-8dbd65ef3e64@kernel.org>
In-Reply-To: <68eb8bee-1ab7-483d-a589-8dbd65ef3e64@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|DS0PR05MB11002:EE_
x-ms-office365-filtering-correlation-id: b453ea31-f295-4399-d438-08df52980237
x-ms-exchange-slblob-mailprops:
 Cq7lScuPrnrlC5lHdFGci+YUsdS3F/CI9fKLv4Y6cRT58bzM02vj9OxEsMdjfPZo1Dspip6iw/ibTYY0LgKEmzWJysGhUjJ31M2ibUxEgAMTNEL5xr/B3HCsmLRfBBz4hVAhnrmZYZdicphO2ZEB0c8xU+3yKHDPJsAmxPAJyWn3H8fmm5w3f76FT6JeBgrAvSzGsMcSELFxmszQKNxHG7FzFHOY+9hA+9OJ6gfv2hWzKLcpWo/4AXEKrIsZ4fTaSeYYZqYA7SrP9dh7x6p0W8WrD+VRk0g56xHqQhNklymIntmu0Fr8xAjws+Ay7OdLgOqa0N/ZlJ2pXQHd/yyTr6jB6NPPvLpOOgHlO0f6xmv2Bk1DmzIxyi80BooxJcHbWKDMKWtaHe9zIYBCixq8IcI4GOp8oS6ciVZgRjlNdT1gOuuOXP4neOc6ScuOvSK63GWrbAPSzA6kT8xdfWdzCcsFsMdB1r+qDgGUzb9gSBy3WH2yc8pa5hQlLCPeWZ8/gMHBoesrExEM1GRFVlrtfG6SjgyOGbTSmtwiaIGCBhvkr2DOxm3XHMBjFCZ2xnytpqH4r0HjE5qvO8E5+BNm/IfOvZqsbKfDxzCnDbNG/nCT6LM8UpibuuhC5JhLQox844tRTOkd/Oq4K4FWw7gv1pQWILJaxxNkGVAHvxJqKzE9LNv0siRQ8fORYDfBvE0qryTcgsQoCUur2sblH1J1lwLqS8qCjcMREYx5ohgwdf/mEiAUquZ36VrG5IaCVuYHqXwpKQihXg8=
x-microsoft-antispam:
 BCL:0;ARA:14566002|24021099003|4140399003|25010399006|51005399006|22091999003|24121999003|38102599003|41001999006|31061999003|8062599012|19110799012|8060799015|15080799012|40105399003|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?epWfGA4sWVePh3TPoCPaTeVZVJ5ytoSPUJYk1vjPnaQlfSXXXA2FG8o4L8?=
 =?iso-8859-1?Q?elioWjcW1hHfqDzzhpqvvHJ1OLjlNRsTQgGPCJ3kT9E1ezur72SGowlkUI?=
 =?iso-8859-1?Q?WBI9Uo+YOHd6XluY0ai+31uxNNgjExsCTGLOnmGTCqVN2rR2eslSUPeh43?=
 =?iso-8859-1?Q?+DM1E8ncrCgooUvAY+CmEl0GEsTXmtNNNpjwxGL73+bz7f951hsINRIqSb?=
 =?iso-8859-1?Q?tOOOxzJXpTv48kR/X0u/j1Cy5cERuq2NyTEj3vL1Is/jmfsagVc//O9gTZ?=
 =?iso-8859-1?Q?U6tpg9RZWJDTZxYQ6liF46ub5btrV2OlyHx5eciYQWZRzCsWSNVKxr1CXh?=
 =?iso-8859-1?Q?onDkprh8bopk7RS0h1PfzW9WbBjI8jpSgeQ8uUqepdYTF7p3RMGG8RAmg0?=
 =?iso-8859-1?Q?Vk7+KHNHdhZih+k8QrfXQXSMqI7or35biRy7H5WXBzy6aOmzMRw9tfWoxw?=
 =?iso-8859-1?Q?YXD9Zj2zY9Mo2520REk3OQ/RLHrjWB6Zgjk+dBdtDTx4eI6G5ZskF32I2J?=
 =?iso-8859-1?Q?OyQ2575wu2JzZHB23lj3foAicjNbAT5QR/P6a7K6RxQq7ilcTas+M/NdIq?=
 =?iso-8859-1?Q?M7PvdURT9M9VEsEFzNXxjGp9P7Hwh2MvAx/mc3EKD5ZULSVN1cwJwjQMkF?=
 =?iso-8859-1?Q?v3GAFbpv+T56Kr6h51NrykG9qLSPWM34V+7AGTS7tk+fQ3YZnhEoRXf7cT?=
 =?iso-8859-1?Q?nhhGrNDmn7cZ3y/mddBtVquVOGRqTP1PiTYYsyoq5uKOOUQt1fIvFi5x7Z?=
 =?iso-8859-1?Q?nIx7KsaTgs0/P3Qxe/uIz6M44Uz/IXCnjT+/2rxFz89Vr13vs4YZKUcYLn?=
 =?iso-8859-1?Q?+MIi7Jr57SOknOoXdzBq0zNCyYueEDyEMw0g0Go+hgJdQ+QvIPffEFSuem?=
 =?iso-8859-1?Q?cxdc9giIbDV1zuOf2NHfmH8//PZV0534VcjI/1NIpCGSlCijffQ+ifsRbk?=
 =?iso-8859-1?Q?CHFa2BxNUU89zh+K9+zvf1TqLlrjKgbA57r11NmA9I/1TUGQP8tM8edc37?=
 =?iso-8859-1?Q?Yr+t1zsue66XGKk9SyE7dTcVHIvjtAEdQ662hcfBl1XkWcYmiBCCxcI3qP?=
 =?iso-8859-1?Q?oktrV/e4BDx/i+ql0R+aKPOW/F3jYNyn+KqrbJexCGwlkWGGCnt26H4GT7?=
 =?iso-8859-1?Q?1We5oDyw=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?5Qw7v+sjPx3j3yAFZt1D5jhIkSzzM8znpdBMu+Xitl36pS5Hz3pfPLNEqD?=
 =?iso-8859-1?Q?GuCs8ykHEFkVhZ9l5Go+mVPCEVDYL0mqj28Jp0aj3q2BNcGPF4MrTP5+kz?=
 =?iso-8859-1?Q?ppRgR6ckOIJUDtdFHwCM2ktnC917q00sLqj4WeqBTQJCOSdQfyxVCCRjVi?=
 =?iso-8859-1?Q?L0v0TTXxg4DmXAOFYTkIBf9L+B8IfUoik/HfdUtAf4pfQ6iJfEr3sqt+Wf?=
 =?iso-8859-1?Q?/7zSEyYqsIl6mICDUPG1dsrPJMBT55tpVSCCGbh+zzHFIHnuYeD9Rp2mNp?=
 =?iso-8859-1?Q?C4HTopTGBlmCyRbdo0ucCt/+SLfi3O1NJvePhmRFFicWnCBYBra5PxR4Oe?=
 =?iso-8859-1?Q?9rMJmXs1AYbXqJu25WQCdlK0r+bPtc9uso3tLJo9jmhBg9ZL0zTbtcE1jl?=
 =?iso-8859-1?Q?LLwCzTwK2Zqrp1jFOJWMv3fhG+KydEIkKRE/mpMJd3hh6vhOVE5GAKS81g?=
 =?iso-8859-1?Q?FDO2aoKAaGBGmR+8wacJL9ek0CSggmRGFKPpZLZxgoMVMUOA3vTFFYgwiQ?=
 =?iso-8859-1?Q?59ovlyNu8voo/9L1CK31RWU/IxPn4suPKW9TsfHbK/0HEIolYypJ6Uv1YS?=
 =?iso-8859-1?Q?SiMlQRUPpptzYFvsTzOjj848bSUNbuF8GW7UJcokD3Vlst72NbHSfaAgM2?=
 =?iso-8859-1?Q?qgfsIp51l8QbycRocuu8d+Og54DllP57Frhe7e6nqu6jrlurmDCiRPDnXh?=
 =?iso-8859-1?Q?gHmu8yoCg1DZ2tyoF+sh/17obmZAr2xB6K+OWZ2GdW/TL1P0fV+54DWd/z?=
 =?iso-8859-1?Q?nMgGHQ7ohouY4kBSqB3p9auHhO4PLZprOM2Nki+gvnzagj7P63x7vX9QE1?=
 =?iso-8859-1?Q?GuusGSzaoJehht65dgtVvQCxP3lWzfLA8EiT1oZa0L/kCzq9dMA6g89c32?=
 =?iso-8859-1?Q?w1OOW6QrMLLtl3R990PZ12d0N/A2/YdfxzLHY4ZdGiugEHfEqdSAXCnoOt?=
 =?iso-8859-1?Q?zcpnWke8TcOcqtVgk8J9+0WuheUbr0XNTj38QbVUYsvHTp3qgeyJqxGBPo?=
 =?iso-8859-1?Q?Z8f6Vwgq4Zu/tSnMSvmZfBL8EpBl8moU+mxp80Gv/Nz1nO7IfSpxxmYWUZ?=
 =?iso-8859-1?Q?25NQdCUxamuZBZ2gMY1R9vu9JnzA9VehkAedjSxcwUultQE+LTSy8tWvli?=
 =?iso-8859-1?Q?64fIzIgCSUZRgVE5Z/pOq4hSVPO7Jr18D84bj++HtuNNjd2JgJ3cAX+t/X?=
 =?iso-8859-1?Q?CvmPCnVFxy5u3LqRDqLqYYI1kuiXF9Uu3zvKKKEFIvlYGHRttyXKSVN0rT?=
 =?iso-8859-1?Q?pkuMUsEjx5RlB0agKLWx2xyo6nol4cuHWXO3gnfmvyv2GtzIcWv4p5AaOI?=
 =?iso-8859-1?Q?1HUyzZIBuLz5IcLrtv9LlX1yIPTKnWClvgvEHJMJ6A8Sc9MEbz0r/RC6NL?=
 =?iso-8859-1?Q?LMELNNizxA1q6iq+P1Z8N4XeTO0A78pwteKz96PgH5v66WzBn6eq3+r6Nj?=
 =?iso-8859-1?Q?ukF+PQfmbUWNtk3S?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: b453ea31-f295-4399-d438-08df52980237
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 06:21:33.4517
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR05MB11002

Hi Damien,=0A=
=0A=
On 12/4/26 16:42, Damien Le Moal wrote:=0A=
>>  		if (strlen(zmd->label) &&=0A=
>>  		    memcmp(zmd->label, sb->dmz_label, BDEVNAME_SIZE)) {=0A=
>> -			dmz_dev_err(dev, "mismatching DM-Zoned label, is %s expected %s",=0A=
>> +			dmz_dev_err(dev, "mismatching DM-Zoned label, is %.32s expected %s",=
=0A=
> =0A=
> The copy of the label is at most BDEVNAME_SIZE, so the +1 char is always =
NUL and=0A=
> this change is not needed.=0A=
> =0A=
>>  				    sb->dmz_label, zmd->label);=0A=
=0A=
The %.32s is for sb->dmz_label, the label in the superblock being=0A=
checked, not for the copy in zmd->label.  sb->dmz_label is the 32-byte=0A=
field in the metadata block, so if the label on disk uses all 32 bytes,=0A=
%s reads on into the UUIDs and reserved bytes after it, and past the end=0A=
of the block if none of them is zero.  That is the second report in the=0A=
commit message.=0A=
=0A=
zmd->label is NUL-terminated thanks to the extra byte, so it is still=0A=
printed with %s.=0A=
=0A=
Thanks,=0A=
Yingjie=0A=
