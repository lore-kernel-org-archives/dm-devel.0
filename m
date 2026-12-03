Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796288599;
	b=wHjNYbwOXfiHKens6+ibldCpmz1g9jOgG+eEpHja2CY6tjJk6EswjJltzBLR2xtsHSTt
	 rOG4LflUl+UcH1Q5b7CDcX8at4lRoDi1YeZqIL57QwSri0lDonxC5uIlj+9zaO1HcNwwT
	 /S2m06L3FrpacKOjW7O94+zdCS7LBLllHdj6hb1oLlI5lqw2Twp2KWfxIFRrmm6JnHr4R
	 hXbIbYveMCpdm9bKh0vZWhn6y6NWk/r6skwIEG7prm0buUb0boIxE7Fsop0+dt6xtWQNb
	 v9HAusaQypNryDIP+g9ZWrnkvxT/u868dW/bs+/wV/eicJRvpdjEAOXWLAQpSiNcfHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288599;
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
	bh=lRJegyJjVxMEfzvATggI6nGRuxEko9UIIoo9hntmoeY=;
	b=GTp9Om9vvG7WplPbIvwF4LMznl6ng+Z5yCk/jZ1onY22PZoqbEWJki0Ei+XAF0o7zHH4
	 ZE6TUp8zBqyMUPYM97vi5umF8Ru0qZP48ghibb55asN8bXjj/DguJx62mujOdVxGOTo2B
	 IDovif8uCth6c6HBJdgJc0BlPQild79H8loj+xDtXwYTz2t3okiDoPEVeBfyzP+N/4oHK
	 qlycbsoAkqYcrnevVw217w+Ypw5+uw+3mZgMakxpoxcXrAMOdlO99wthk9Xu1d/OObIFL
	 umWu+0fjj+G3j+WA1DWHEY/XLAtIxOj5dQw/biP/yUyyMj0cR2GB1pLnT+o/EKd7yUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=uBgfvJIv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.86
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19013086.outbound.protection.outlook.com [52.103.7.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE2A606A322
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 09:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDE2A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=uBgfvJIv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BNJEN66vsJO27T9pUqaxEnQY5cVLQh9c9131kgtvvpiIhhkMlc4aQx2nNd/ekDAAVdzNNiEiv0xx4vkOU9K6a8CwiJK232/ZwvqvaMqRU7aqFbT68f4o1vG/Io+8QItLEqCwZOfDlIEZ1APaynrpe7pOnP3r4HV+k7JKUIv7r+WUB6M8o6N45iS98rph9Md0+XT8S1fb5UPENlzNjDVZmTQZzG/1oqz/R/qyIcvsFhy+IVcYdBlgIf/vsK8Sk4ssl27DoPFFw4cbXnGfvdZopR0ukqMitVGsHDyj/j0IJhO0CFB4/dVq6Jh4IbwjBBV7Lmyt3jCr/XQRkqsOhpI0Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=lRJegyJjVxMEfzvATggI6nGRuxEko9UIIoo9hntmoeY=;
 b=MG7uIvBQ/Z24hCV6Al3pGWX50yw7Ed7pKA1LX1bEVXHMNfanzYJENXa/0B+rs2M8iDLdTgNHO21a+t4J0Ac7Cw7cihAvE0uE75YB3p5dzT9734/7KK4618lcRvb9HWGJfLK18dnUPg1ebMiFv930LPR4Ew7OIaiKCN4u30SjhukV+A+PtWMHFpx4xuxyiib8U/z/HvBl3VWrXFvHX0VPJYwA1AXJzV7k+popgrZkqEGujxuj1njn51YLPi8coU/c2mvYYUO2cTcadq3knBSFupu0c0TcR4xrlqt2qez9eaggBwuUgrY0nT0KKQ9QR/zkwH4/sdbhbkL70ROqkjYDpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lRJegyJjVxMEfzvATggI6nGRuxEko9UIIoo9hntmoeY=;
 b=uBgfvJIv6mY0cSyafBQoFUs0Kj1A3HVLvWP6XBhpQ/ztKXJPPWIwJAhrd77hT6uU8qXD0I3x7KLvC9GutCIiyG7bPVtcOpCDTd3f+tfqzylbiXwVgrWHDK5gfwMZ2qIWB48+byDmMd4MXXx0A1ovCJrwhvDIN6yCom1aYvn6seDS5YAL+agmFY/FPXIy0LGMQYff61/874ztvudDNhDCsOMvBhyALX99OD4rzrnXWqZWWhxWT5YYuBWxSGfhOvPmJdRrqcM2pMMQgYnuFcQHcssGJT0U9YcqEi4zq3a5Q5j6jwI5U6s2OQCW3DuHWIhyuhi3i+HIPbD2NArrezL3Og==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by PH7PR05MB9755.namprd05.prod.outlook.com (2603:10b6:510:275::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:03:16 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 09:03:15 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Hannes Reinecke <hare@suse.de>, Alasdair Kergon <agk@redhat.com>, Mike
 Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>, Benjamin
 Marzinski <bmarzins@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Damien Le Moal
	<dlemoal@kernel.org>, Dan Carpenter <error27@gmail.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH 2/3] dm zoned: check the metadata zones before recovering
 a metadata set
Thread-Topic: [PATCH 2/3] dm zoned: check the metadata zones before recovering
 a metadata set
Thread-Index: AQHdgOY//8Gzs/C9QkyB1LWx+AMK4bdK9yiAgAARTQA=
Date: Thu, 3 Dec 2026 09:03:15 +0000
Message-ID: <20261203090314.1181105-1-x-professor@outlook.com>
References: <20261130161425.3535695-1-x-professor@outlook.com>
 <20261130161707.3536733-1-x-professor@outlook.com>
 <900973fd-f91a-4645-817e-b9f7b308c3cf@suse.de>
In-Reply-To: <900973fd-f91a-4645-817e-b9f7b308c3cf@suse.de>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|PH7PR05MB9755:EE_
x-ms-office365-filtering-correlation-id: efd2a8ab-1b38-42f9-1192-08df511c446d
x-ms-exchange-slblob-mailprops:
 Cq7lScuPrnrlC5lHdFGci+YUsdS3F/CIC0/KQ0tUHwuoayNHQPT9R3Sx0mGnJtrd+RI5EmFE2iMsJ9XrgzwqbxCo+xY/sTciIRi5MSL2wPulHrD79L/mKRmyEF+eQ0j7a73SqbQyUyCewhxVjfnpKh4RMCp2YM6h48yrV6R/Qtjl6JDscczkedDiIW4S095dT6KxwCOgVSXqaTTbe81afZ0bryGxBfKnzFt2brDkIoh2BiTRhj5BNWUReMz4XXhBajmnz5PS148QfnMHMs4JkxmYQugoJmHy0UlWZSRGjn19QP8jZYtDZFb0sx36pcsM4U2G26g4SIAOEYzZZP5cPHpHRix0Wcs1Pz9GhYVX4flEiSh4wvEI8zjFHFwWuidRYotOVwtoawvIIKEIWd7uOJZky2LFXoeMPSLIFezxDjLpe+P2HZX10dG9s6X4sDFhPRGgPlvqu+FGfQ8eBUr3dBf5IoE9q3CJQ8Mvw3q1mlBxUrwtt8f7BMDLbRC0Dfo8RyziCpuDxU9LNvztJ63pPikXtAk2kSG2WntW2TGRbChQSsjIssEhrpzEiqsq492w2j+QDKCPAEn9hYQvLMMj9L01hepNtFwRtnW202E5EDHqPoQCWRdP7UNcDUB74byG7YqvZlhMTDBOpEKtQw9ep5JQt14Ei25bVRYE0lkCVUlOQ938EYlZtUaEvJ4ay2PrqpsS1IdMxFjs3zkd2ekDdqnMuMATJCShNMQiP4CtKjgesUNjt+n8hi92xmJHbksBVSCLLMRRY/c=
x-microsoft-antispam:
 BCL:0;ARA:14566002|24121999003|8062599012|8060799015|38102599003|4140399003|51005399006|41001999006|25010399006|22091999003|19110799012|15080799012|12121999013|31061999003|24021099003|16051099003|3412199025|440099028|102099032|26121999007|40105399003;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?znj/lyVyJ2UpfD54qB5hsn8aJjO/H1JVFJuiaCDGunj6U6x3DhWKcUqvbm?=
 =?iso-8859-1?Q?P7TzhkE54WZaTBy4krwZd73gmx0cqQM7sNidr/vnkEHIdDG+yFNV17phXl?=
 =?iso-8859-1?Q?0fh82l62y5V6GlXaowBgMslg+9684bhLtJcmju5RluPzLgJZlM1nygUICM?=
 =?iso-8859-1?Q?o4wmDQFxXQOfB1qG9Ddr3RWlrBdRq9MIiBOiyF2V9S7AWCQp5LvhV3E2VF?=
 =?iso-8859-1?Q?WFrdo75MDdACkLUtSzvdysfxlomcc/C33vr/Lbui9A8GRmoonI/EjnH+3h?=
 =?iso-8859-1?Q?zjHkYUIFMGJfr7TdBa1HlpNYYvhMBZ0AfN0uFfLyjkzBLuU/GU9N0Xb7ut?=
 =?iso-8859-1?Q?yhQ2FA7HKlBaFz7JJUw81bhyrgbBO6Cv/GRj3umUI9MVXb2ejggYnnm8la?=
 =?iso-8859-1?Q?GtpPCiltNeHk7olzFCFPPOKcNg6K5hR88j3hc4NtJUyHbgsHM01YEjolFR?=
 =?iso-8859-1?Q?eb3W5uQr1xD/OuPbxEVmo32/9TUcJB1BqtlSR+jEuXjYhGJCuW69GnxfGI?=
 =?iso-8859-1?Q?zRvhjM8QsiKywO7/fHDFZL9H5CXlH4JpgdyoN9vdTr2RRbyS0d0T9d22US?=
 =?iso-8859-1?Q?ZvVfFaSdg/iJ3BbLRVj8R5DM0AMspdwCb61tJ9DP8TkotXFquDWYrwvKYR?=
 =?iso-8859-1?Q?DKQ3BG8Jp3SmX1D9FTR4yNnNN4qUiEhNnR3VGiNzF/y6f/jJjdh71vdWP4?=
 =?iso-8859-1?Q?pcFwIZA0+aQ2lbV0iH6rgNYjOMYhV7zboh0irWk4OspOLJzbFI/Uhlg8Ga?=
 =?iso-8859-1?Q?At2UpLPg5O/p32B+0M0rJRpPXtge5pi1STj1hcl8NqcONcrAvqRfRlgBEe?=
 =?iso-8859-1?Q?rpy+pwT8/h/tx1rYTJIrUBM9kh6jv4XgnPrAbKJtygB2nZ0Z3X+fiXO76I?=
 =?iso-8859-1?Q?uhqwG3miTRYLJYK+bsFZ1G4dXGfEIbJTN01Pbll2u0PPyKcc4v6ObBKFhk?=
 =?iso-8859-1?Q?2YXv4L4SYNNplxRDT3VgZziNKzXuCXTQBnLCwrfRmr8TaAxlsnCNRj3CIG?=
 =?iso-8859-1?Q?mYT8Knp1qDF7i/wJIGLzvaV+B+xkqN7y8B4UScY5EqMI9t120ig3Gd67Fq?=
 =?iso-8859-1?Q?IZlNp2mdwfKeXMvTJzBCp/UFNzEu2g4W5EQobe7VlJhrztJ2FK62PoFxSG?=
 =?iso-8859-1?Q?9dUOYvGGPLRosqLIO9+TBHCpN+5LR/wvMk9IhuGCsWMWV5u2PNmBgg4RCw?=
 =?iso-8859-1?Q?Fq9gcE+NsHjoPVMOON13cHVBGhdganogbVM=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?yHuau/Q9SMau5Hlfa+JzeIZmsce9hsGVuz8hopbk/WljrUhJed9C/lPKMY?=
 =?iso-8859-1?Q?p97Nuf9QtvBmHqdZF3I5gjS6Gzq424K4cAoJhyJnpQncIwFWHXxU3RniE6?=
 =?iso-8859-1?Q?FFd9u7Ldg4XhTHGL1PzOkKTibTimNF2rGPiHjnDUT2/zh5/k7tHR5YTeBr?=
 =?iso-8859-1?Q?R5V+t+nF2EDmM69WbxrbbF9kVAVBKYobh32HE3v8HYSNpgwnR93zz00nxp?=
 =?iso-8859-1?Q?6Cpt6kNbN7ynvLFoN/S4NW8DA1Pd9G371n/z9tn/t4kh9lIqFv66Yk9ID0?=
 =?iso-8859-1?Q?jNFsVEnxFwnNj5JhacOHIvNeEQrl7EOsDqsiSWKyfVuXEUtMMRuX/KGeBY?=
 =?iso-8859-1?Q?iA7SkwLYFrghFn1JUFljB6sXzNrV3Hj6iUMsHtHz2N181a+DtS+QA+idI8?=
 =?iso-8859-1?Q?9gimolS7rniEC7v/MEBX5ewcrpQ7lk4nZ/Y9RkZqfs51BkvOD9Iqi4SSuq?=
 =?iso-8859-1?Q?CXJe3lUBSnbA3hHH7s17XYRYQgfDbclNUyvHeuISdgNdlMET2sdi0i2TXA?=
 =?iso-8859-1?Q?Oc8v8T8IiC09W1EBpdx0Ftn6abkbiNWpB4Dqrev2UH4xY98AwMJUGUkAwO?=
 =?iso-8859-1?Q?V6adg1aAUGpSK8wP/t3dxcvqhLsy7ZKpncM/lQII7eden5UbXVTn6MxTVJ?=
 =?iso-8859-1?Q?jE3LKWOcVqfB22tTrRGGKSxb0HahGV8e5guAjCebg00Uh0vwD3VgshC3ZT?=
 =?iso-8859-1?Q?jJcUFiZwx2t8XYF4rlLEri/xYFTTJ3CHZFh2H84iMHQP0aRQaHGEOGLQ7R?=
 =?iso-8859-1?Q?3BV2Ti6ZNp0ah0ppi1x4SrjiWmYzuNTHgLTAsdY4pJRa7HOvOpwhBYoieZ?=
 =?iso-8859-1?Q?S9G5DyskFR75M933arLr6lkx7xDi2qKDNsHdvYieBk47xEmGqELABUQGk3?=
 =?iso-8859-1?Q?SEuzb9jEY7N3TjDhzfOuyTTJ8Y7I4D4v3PaUMSb9CkOdcGIhY7fXKpdaVQ?=
 =?iso-8859-1?Q?qX9b9dDuWuvUG0ORPmYCrkbISwAx/3lGRWdd35WTvpmrr0zeSTLTYLGOvf?=
 =?iso-8859-1?Q?qkkF5rTDsU/J7uMQu2AowFUjAJosUeKrQ9ZrbX6o3VWFhUGNhwUzHlXq3e?=
 =?iso-8859-1?Q?cq/UavJLC9uh/xAXwEI06BnB3NfhQw4pcYYp7uxka/WSFKDSRLiWtt1e5Q?=
 =?iso-8859-1?Q?Q/tvHe3s09Hp97pRzXs8LCADesEvPRv10TDZyCP+7pXuTnHNNbU5zDemTv?=
 =?iso-8859-1?Q?PmLfLzzqvjlXiVUFNHiORs85gxSSW6bLIw0FS7M4oocGarwXuecp7jCBXc?=
 =?iso-8859-1?Q?onBQVXQDges6LyGlEhTjrYOC116/47X0IEaQrPvE3EIBKnemcRRhTW/RX4?=
 =?iso-8859-1?Q?BXcZr9LX+dIvWcn2YGyp3goBWR8MF6dfC5NvxJ4SJ7ufYNXDbPyRA5OWEP?=
 =?iso-8859-1?Q?VY4rPvuqHN1eBPblu9+Ti7ZVLbklnL4bcxSkk0wqw/0XwtBbtM/bUQdEZ/?=
 =?iso-8859-1?Q?mFJBuwWRsORoGRfu?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: efd2a8ab-1b38-42f9-1192-08df511c446d
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 09:03:15.8434
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR05MB9755

Hi Hannes,=0A=
=0A=
On 12/3/26 09:01, Hannes Reinecke wrote:=0A=
> But now the second iteration looks odd. Surely dmz_get() can fail here,=
=0A=
> no? But can't we move the 'set_bit' call in the first iteration?=0A=
=0A=
I don't think dmz_get() can fail there: it walks the same zones as the=0A=
new loop in dmz_check_sb().  zmd->nr_meta_zones is only set at the end=0A=
of a successful dmz_check_sb() of the primary or secondary superblock,=0A=
and zmd->sb[0].zone doesn't change after the zones are initialized.=0A=
dmz_load_sb() fails unless one of these two superblocks passed, and the=0A=
tertiary superblocks return from dmz_check_sb() before the loop without=0A=
setting nr_meta_zones.=0A=
=0A=
I didn't move set_bit() into dmz_check_sb() because a superblock can=0A=
still be rejected after that loop, and the two superblocks can describe=0A=
different numbers of metadata zones.  For example, if the primary=0A=
superblock fails the nr_reserved_seq check and describes more metadata=0A=
zones than the secondary one, set 0 is recovered from set 1, and the=0A=
zones that only the primary counted would stay marked as metadata.  So=0A=
the zones are only marked once dmz_load_sb() has succeeded.=0A=
=0A=
I can add a comment to the second loop in a follow-up if you like.=0A=
=0A=
Thanks,=0A=
Yingjie=0A=
