Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796288582;
	b=SfGHQS742QfC6oV3vJPG6QfaNPna7SnqUGpfjaQ2RcKvkquIITbHlXF+fl32W00KtB1Y
	 uGKO+w5dbmtqGyTqujBs2BBoBwCP2/vaxVA3pdu0lsrLMF1Y5iIq9vT/5T/QFzNRtsyI2
	 UQSBwzHJZdu5WYcnoAHxPRVtBzt77P1COaoeGkqKVh9EhC62ArQSmHHr8BvITf68/85lJ
	 +oJAQa3ZIdGOTni5SNzmMdi6R0oKYHQsxrPp0tf2Aky/EQtaV4ZE2UJce9rb27KG+sVH+
	 GnHrSQWSfFv29Xj2toXXbqSJ6CrdgjqrgZ+QMdNbVEHmdc8kAK2D3q3flu4NgMAyKnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288582;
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
	bh=iR80tRdF1ZW15gISYep4JHy4qZSXYcXrPhwqjVNMpK8=;
	b=MP5Ot/znrtQWLu1VykSjcKzoKikYQMB9XJIwPaiDAU0jfft1Xfgs/hpM9E0opvkClchD
	 ncauRs6oAxrfk4+0GmJnTBvlNSF534zgG0Tb767bAja4CggJN8YfKxl0eRHVZYQBsl5bP
	 nmkGGlDEOUizvWO4Slpu4F4jzKcY2Bs2PLx3mEbtzBXzmTB5U0hJiYD8FzgDrpeyeTmmD
	 4fbJR6LjdpcXGXxuviZfEDU33A945NyDLWb/xoo71BHf44M4UXQ75bzWeo1FJuVwYqDcj
	 v3ldJ31ybgwMx9ndeqj4P4XFeuEsk59FJZs5jpZpzVDYmE5ngLxkPJb2rtgiDHirVrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=mfI6RqWO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.61
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazolkn19012061.outbound.protection.outlook.com [52.103.2.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB27606A32F
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 09:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB27606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=mfI6RqWO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CEVTfo2Yp8TmSuHXeU/CiRgyW30A8wqOcEUTMSA+CpwLSIVU821Jxf4d7+cuSI9oUm8t9YRq95jULxLNPAvH9Cszhgpz+OKU3lIdG6tpwGf/jU8cM5vpRDkndocjuLlT82E75o1v2SCXcS4tORC5aQBrgDnsgANIJLoWh9bs74pdGndsWx4+3ywkwzSA11tlY6gx8Kjak7W50FBLaQvFowJbEvz33CeCPwKwAPkVY1TMCFYdavqv+PE+wu7+ycwflpjx2VarLbxCvBvUIjRg3NaYxktaTyTgwLMSFPVUX7Yp8nNZYQf2imrTyhOjdQRIxmTr6exdw25MGYgnFCZQNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=iR80tRdF1ZW15gISYep4JHy4qZSXYcXrPhwqjVNMpK8=;
 b=A5Aq+8oDSZEuCKNsFWaFkqnR+GHTB7RoJkAgEy0+KUs6X9xelYkeO0Argsu5dS/iBNRQm45Pz7iPuKMuYLmtezrYV7sV+p6GrM4y3z0LQkBMC7jPjxFvo3p7O923oPwFaDONkapHxZpFPy40JiRLPbxWSst7r3yHbu/9sd6eruqi4t20bTzIeztNVKK6eKdZapZiQBNZ1bAJOA7oeQCH7inl1sraerCqmwYw9khS8O+zve8EUCmkxz+3WVXKZhodVKcxGYa0seEtXRlBOQ8jp9gcONNZwbOjoNPPAPl0M+i2Cib4WFN3bJ6JWOP0sjErVVE36QGd27wSoHgbC+4geA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iR80tRdF1ZW15gISYep4JHy4qZSXYcXrPhwqjVNMpK8=;
 b=mfI6RqWOtIapYLYYjNMg8BQjLbu+psZB0+GTySWG2/e8JNR0g5/U0Fim8+ubmtVY609v0Je9jVcOyoUitwea/qeG3gDrM7Yoz4QwiZuEDQTk8t9pasQoYFLB8tCJK9DbWOrYB+UrKlpyLYM9iVglZE4FSqhpjZnAeEEdjWBSX0u/Nc70gl8mCsboi8XFYr1jag0I+hwJwgm5CN6Zt5VhxulWNFr70RMuOnErUzuyAfeAOJL1jeK+DACX5lk68hH2sd14vgWMn7/MX1unQiJhx2cAoLoc4ib3ptlDTYfTPmhTLkh5VzAM1nuJ1KWZN03qmXizUiec/mwZWNgq86Dn4g==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by PH7PR05MB9755.namprd05.prod.outlook.com (2603:10b6:510:275::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:02:58 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 09:02:58 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski
	<bmarzins@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Damien Le Moal
	<dlemoal@kernel.org>, Hannes Reinecke <hare@suse.de>, Yingjie Wang
	<x-professor@outlook.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH v2 2/3] dm zoned: validate the metadata layout in the
 superblock
Thread-Topic: [PATCH v2 2/3] dm zoned: validate the metadata layout in the
 superblock
Thread-Index: AQHdgwUXG3pKi9b2ckOg6iO/99IM1w==
Date: Thu, 3 Dec 2026 09:02:58 +0000
Message-ID: <20261203090257.1180970-1-x-professor@outlook.com>
References: <20261203090240.1180833-1-x-professor@outlook.com>
In-Reply-To: <20261203090240.1180833-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|PH7PR05MB9755:EE_
x-ms-office365-filtering-correlation-id: 03ede1f4-cb7a-4733-1d10-08df511c3a3a
x-ms-exchange-slblob-mailprops:
 Cq7lScuPrnrlC5lHdFGci+YUsdS3F/CIrNC4E5IOlksK5HVWzGWd8lqtfaWvK3xHANIWFtFU1In1Bh0Nv0Jnbr+FS/FnXMHKu6LjwzrWixX7SB+r4znnhw2DmkhiXt3iOLU3v00YqwqRiY86rgyYYhfYM4yRKBCF8mPcX08sq5NU3S6MKJMi6P9VlSG5UiSCQLKjrrgit9Pt8WFuebno945MSGOqsvaYMNg/WNn3yrNX6+Pr6RnKzmOBuhwH7JwXsY+0mz+zX2iQdP17P+CTlNjtUvnkG0NmiEApoz0Nj5iiLzci22+AtceIYzxrdzaTfnIzM9g7nGnPgitvd+gJ5Yo5p/Q7nf9RzItJvQK5SdUDc2vqRw6ozJlJ+5QAGUDN84hd36e1lenBprrXKOuvHkAW1jsPziElIiY+Z3gewX1FcqefxRtHeqmTcKI5xTDKuFyb/v4efPnpjo1X3G/rAJM4o95tk1T4Kc+qjbLRPGmWb2uir93AkruTNc12Oixv2WYpO2Ez+MhOd1UvH0jiUyWoz6CntQP2RMx4/zxiPCf7ZV956bXu2VORuz9K+nvSWtn02j1krpL4KZkztsgegzoNtZX4MJBOAkvd0sxRztiU5Mrov49lzTP/zSCc0c57fBaiI/jw4bnceqD0+Oik32KkaQ/GEbLm/w5tBCzhrt6Pwg4h2QGsaAmppeHvKiyfcbnA/LuiKp5LRNOeIUtGUAXhNsftj//ZIR7HPMg6BpJRjTaYvFXMGmnKc3Z4k+oO2RWJ/9yG3xk=
x-microsoft-antispam:
 BCL:0;ARA:14566002|24121999003|8062599012|8060799015|38102599003|4140399003|51005399006|41001999006|25010399006|22091999003|19110799012|15080799012|12121999013|31061999003|24021099003|3412199025|440099028|102099032|26121999007|40105399003|1710799026;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?0kASMc6+40p1fINbdvm+w0kp5lPIrxNyUD9EkrYJC9wrxiFWwftWEPDxlo?=
 =?iso-8859-1?Q?Ocg7E+sCvb4FcHIqcVQrLdJAm54jWlzpjMKeub86pxHWJoXtq4ZtCJ7hD8?=
 =?iso-8859-1?Q?1+Xv1nR23osPyrJOSwHOo7Dl59fFi6NFpH798tivjMtYTKCH01oKiEztIY?=
 =?iso-8859-1?Q?Kef+eLp5d3HLbchFEKGXkZT8rRHjRx772fFHRPt+m0N7CaDlhYDcjmeU1H?=
 =?iso-8859-1?Q?hkW7OQpP6irh2Rvuqvhh4o03p316Qr2sC8wjm3WiJZcEDt3s//CAMNU+/7?=
 =?iso-8859-1?Q?Ni8w2NL86klPmofWsNPuysrHw3fxFIqLrlW4OyNiZC/hmUUHjTSrnvH96U?=
 =?iso-8859-1?Q?PxO88Pp5AWeBSTESGa/kVgliOqV6eW1Tkr6JtsC3r5y2qZI4Tl5CZakzgW?=
 =?iso-8859-1?Q?GhAPdv58zh2/X9Cp8vrHf3uqnz0+P0eN6KvNJtzrSmgiwEHSPmdxYryxfR?=
 =?iso-8859-1?Q?Fk9kzc7SOPX9gefxrxV3PCC+AugRSiQZMvaV/kSMYz/9CKX1JPCNqgVgIM?=
 =?iso-8859-1?Q?8jJ7kspE7gsn+XLihRp2hFt/7MF5jacs+ctxHwaiuS/U4AahakN3254UG2?=
 =?iso-8859-1?Q?YGiHX7wEP+mExV1Cjd55tAb4IW4ZVOX46XnNepOZTkbG3UbDye6HRnhtcH?=
 =?iso-8859-1?Q?fIAuSzwAlLXaf0WuLkzquPMjIoL9mKFK0eXcByhnHcg38qlkSlJeNtWv8a?=
 =?iso-8859-1?Q?KFAV3ZKToIFwWijBm8H46bEjLc3AuoM2fxkuCIv/UX3z2OjeBNHesGDcw2?=
 =?iso-8859-1?Q?CF0nyDzZ/0QmPxg5WgZPbRNBSveyXC0EgKwNOXF/upGSBudLfls7e1G1YY?=
 =?iso-8859-1?Q?uzJVaLsEEenUYpGITm6+lyQ7nSmNIlgFblgySDSxmSIw+jkurNHhOAxaKS?=
 =?iso-8859-1?Q?22UPKDTIQJVDYv3thhTcneovX6vOlcYbvIr66DpWbHi+YhEsAR2B2Equqh?=
 =?iso-8859-1?Q?3tcCwpZh4oMe19wqlCZL/t32/9aAm0q6UCThN34XE8yTgOSCWbGK0Eusiw?=
 =?iso-8859-1?Q?GKxWFLuWPn5nT+2ODXMMrigzYSFYdqyB33QsJsujDehmDVRIRDEXvgrtJt?=
 =?iso-8859-1?Q?3iCyXZBDxe95OYQ0fE79z+v3TJTmO3eBfy6g1pog5y/40xVZecRTyH8vq9?=
 =?iso-8859-1?Q?xzKfAqbUAYc1icHAbRV0aHsP3k1tCTSftuMPAoQOMXEoLLKQaJdK0fZtFp?=
 =?iso-8859-1?Q?Iq/TI0wF3gqrHCmlqW4Wl6VOYTKKDIR/St0=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?QQxRmA93A1IZsrVhLaHOPFujst0qieGm0AJBywV8W12u3r75l+CYTamX4D?=
 =?iso-8859-1?Q?JX39YEX6ODizpYnk0f1xwmwb2CywrnGo18CRXBTXwAiaDixTjDVd/uFleC?=
 =?iso-8859-1?Q?lDyTHcAH4cfj1qJ0vG/OS1da4dqd0UXOyEne0otj/wuHL5dIX3IDE3i3os?=
 =?iso-8859-1?Q?fAgaWPTAPvYHBCZXadaWdAmP9y/KDGXKY1BVPUmN1rzTrYqAkecN+f4WgY?=
 =?iso-8859-1?Q?MTEdiRJdLp1pqwHDlL5QsTNd4pDaQsZ7r+NlY53skJlbPFqkbt2mOvYrGJ?=
 =?iso-8859-1?Q?lTx6e9LIdZKNiXdZapMqHNgj4k1AeN3W6LOPq3wj6h1CztgdaZt8unEVju?=
 =?iso-8859-1?Q?68CxR8NV2xIFMaPa1DONOtA03nGlmQW6jaPWt8XqiEQYTLTkTkJPE9bLtq?=
 =?iso-8859-1?Q?OrVOVMoeLZsTV/dquPrlGgI6wwlp2fL6gK47sofDjbiIdJJ1s3PRTQ0nAZ?=
 =?iso-8859-1?Q?4ADJkIKAQyZTwFYzjg1HZwCLk7lA+Dzs65+nrnSaFFvwb+GOUU8azBsfsf?=
 =?iso-8859-1?Q?XJtLctNiI6t/eW4OwTdBcQIwVdOYdqEECl3zkbAICqJcLm/mcnvtef0e/S?=
 =?iso-8859-1?Q?oCyGLFwdhTo409/fkfux50PZZZYNU9zyvzxdXEvkYeCJYm6x1OnjttnKjF?=
 =?iso-8859-1?Q?PPQBmSlrGGexV/ZeVtSM9bbBtmKhqgNScSERafIhHODLxE/dcK1aTWjqQH?=
 =?iso-8859-1?Q?wXSfd4YGBK63ZlBEfdQ4WAW04Wh6Wek/IloOLEtfXnbV3fLe135A0ysRNw?=
 =?iso-8859-1?Q?GHggjsvJEgboF7qxpgBmdTGzfBZ0dfII1Sc9rIs/jBOs/w6Vz+uO05h2IO?=
 =?iso-8859-1?Q?+5muTcsjrnrjuAq7b9RGNr+kJCl5NiPmRtlBpPl40ZQcOiIUo2fsUgdyEG?=
 =?iso-8859-1?Q?DvN/d/Yvznyym+RgU8CAtGtOcCWbTRMXBbRHd1OF1jCT8bgkEpbBYNrcBx?=
 =?iso-8859-1?Q?V0KDAFDrmPs2AmAx4Ef7PJ3sjXlM7LWCbv32McZ5Wqp/aWHM6h2565ezWM?=
 =?iso-8859-1?Q?LyTnsPyzfcdrA/8EUvMGvBTuef4bx2O9pCrh4lE/NbuifkTZpgK/rnSGil?=
 =?iso-8859-1?Q?MX7zunBxjQhxKNTIM2hLuFGuBmCFZxbLjU2N7E05XXtIsqSi8YokW8saZ3?=
 =?iso-8859-1?Q?AaiMNdVazuIZTkZOQuMhi2xCru9P3L6m4gaEtRGQB0XbEpcoL2C9dUyuXi?=
 =?iso-8859-1?Q?k7b5kQj1nYUOx6DkMFPMAwIyGQW8AwSAhOhecHf/J5ojuwS1UUCBEmxHhY?=
 =?iso-8859-1?Q?GWR+OH9fAPCb6OtwYM3pwToYkdnuR8N5hirNwmuMraq3pS0VNUVYAkmhZq?=
 =?iso-8859-1?Q?9x2nOVqWrbSu6ay/7tFoRxOgfiqjWSV9H13VsdpCeIqX5YAcgvvLpo9JRZ?=
 =?iso-8859-1?Q?EGBvVGmiLFdT7dB1Cj3azZek0jZirjY1zUwK8m3rMn9Gl29ocHVLm0yb/D?=
 =?iso-8859-1?Q?1fvKx0Jhcj7P/EEn?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 03ede1f4-cb7a-4733-1d10-08df511c3a3a
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 09:02:58.7337
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR05MB9755

dmz_check_sb() does not check all the superblock fields that describe=0A=
the metadata layout:=0A=
=0A=
 - nr_map_blocks is used to allocate zmd->map_mblk[], which=0A=
   dmz_load_mapping() then fills according to nr_chunks.  If there are=0A=
   not enough mapping blocks for nr_chunks, it writes past the end of=0A=
   the array:=0A=
=0A=
     BUG: KASAN: slab-out-of-bounds in dmz_ctr_metadata=0A=
     Write of size 8=0A=
=0A=
 - nr_bitmap_blocks is not used to locate the bitmap of a zone.=0A=
   dmz_get_bitmap() assumes that there is a bitmap for every zone.=0A=
   This is not the case if the device has grown since it was formatted.=0A=
   The bitmaps of the new zones are not part of the metadata sets then,=0A=
   and the data in these zones can be lost after a set was recovered.=0A=
=0A=
 - The mapping and bitmap blocks may exceed nr_meta_blocks, so that=0A=
   metadata accesses go past the end of the metadata set.  This can=0A=
   overwrite the data of other chunks.=0A=
=0A=
 - nr_reserved_seq is checked against the number of zones that remain=0A=
   after subtracting one metadata set, but nr_data_zones is calculated=0A=
   by subtracting both sets.  The result can underflow, which defeats=0A=
   the check of nr_chunks.=0A=
=0A=
Add the missing checks.  dmzadm creates one bitmap for every zone,=0A=
including metadata, read-only and offline zones, so that volumes it=0A=
formatted are not affected unless the device has grown.=0A=
=0A=
Fixes: 3b1a94c88b79 ("dm zoned: drive-managed zoned block device target")=
=0A=
Cc: stable@vger.kernel.org=0A=
Signed-off-by: Yingjie Wang <x-professor@outlook.com>=0A=
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>=0A=
---=0A=
 drivers/md/dm-zoned-metadata.c | 22 +++++++++++++++++++++-=0A=
 1 file changed, 21 insertions(+), 1 deletion(-)=0A=
=0A=
diff --git a/drivers/md/dm-zoned-metadata.c b/drivers/md/dm-zoned-metadata.=
c=0A=
index a6b8372010d8..64e0edaa0044 100644=0A=
--- a/drivers/md/dm-zoned-metadata.c=0A=
+++ b/drivers/md/dm-zoned-metadata.c=0A=
@@ -1079,7 +1079,8 @@ static int dmz_check_sb(struct dmz_metadata *zmd, str=
uct dmz_sb *dsb,=0A=
 	}=0A=
 =0A=
 	if (!le32_to_cpu(sb->nr_reserved_seq) ||=0A=
-	    le32_to_cpu(sb->nr_reserved_seq) >=3D (zmd->nr_useable_zones - nr_met=
a_zones)) {=0A=
+	    nr_meta_zones * 2ULL + le32_to_cpu(sb->nr_reserved_seq) >=3D=0A=
+	    zmd->nr_useable_zones) {=0A=
 		dmz_dev_err(dev, "Invalid number of reserved sequential zones");=0A=
 		return -ENXIO;=0A=
 	}=0A=
@@ -1092,6 +1093,25 @@ static int dmz_check_sb(struct dmz_metadata *zmd, st=
ruct dmz_sb *dsb,=0A=
 		return -ENXIO;=0A=
 	}=0A=
 =0A=
+	if (le32_to_cpu(sb->nr_map_blocks) <=0A=
+	    DIV_ROUND_UP(le32_to_cpu(sb->nr_chunks), DMZ_MAP_ENTRIES)) {=0A=
+		dmz_dev_err(dev, "Invalid number of mapping blocks");=0A=
+		return -ENXIO;=0A=
+	}=0A=
+=0A=
+	if (le32_to_cpu(sb->nr_bitmap_blocks) <=0A=
+	    (u64)zmd->nr_zones * zmd->zone_nr_bitmap_blocks) {=0A=
+		dmz_dev_err(dev, "Invalid number of bitmap blocks");=0A=
+		return -ENXIO;=0A=
+	}=0A=
+=0A=
+	if (1ULL + le32_to_cpu(sb->nr_map_blocks) +=0A=
+	    le32_to_cpu(sb->nr_bitmap_blocks) >=0A=
+	    le32_to_cpu(sb->nr_meta_blocks)) {=0A=
+		dmz_dev_err(dev, "Invalid number of metadata blocks");=0A=
+		return -ENXIO;=0A=
+	}=0A=
+=0A=
 	/* OK */=0A=
 	zmd->nr_meta_blocks =3D le32_to_cpu(sb->nr_meta_blocks);=0A=
 	zmd->nr_reserved_seq =3D le32_to_cpu(sb->nr_reserved_seq);=0A=
-- =0A=
2.43.0=0A=
=0A=
