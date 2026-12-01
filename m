Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796127308;
	b=2/Dxordkg1kTo8xLrfD3DldmAS7XBh5t4WNRcg5yspXLDxcYUqo9ILieXihtrx7Er/Fl
	 vSF6VJ6C218nLe7BqQRqu2eelgBY+PR+ZbaJugFP+XKgwE4pmw+wP2Rb33JCM/CqtFZmq
	 d+6WIcyQqFkcGpajwPm+u0dMSY8SX50rSk0LD8KHYNFNK4Lhs2Vowzs40oFifYBpVhaHg
	 7pMXFpKYEUUVxHWD1s4EQ9Q+Ef7hyYBGEtFubrnHiWf7byUOdfO+8iUPd5lbjLU5UATaT
	 ixASRyUlKTFHdvcK6opd5BHhtTndnFelbDKdBTjBCGqkeMExSRBskCVr0XK9N21JyKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127308;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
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
	bh=jjUP/hfr24ILbXr6O79YUcezzG/rBEsTLukSX+S6+nY=;
	b=DZkV5QIuO+q/k2hEV9jpp31FJsVLVgYc6TKSPqlyBlKL5M9yvPwXv0DSidUyD4yCYL8Q
	 LmFIQPNmQQKbRc+mPM1bX5RgFG0claF0XDw3ddmZ/lgBjKbnrSrYpi8TT2c9OTqirORkO
	 s6tlm3mtSTnJMahSUp9L7fykuIs9ZbgI77/13KTr5xIcjGJDbBME2rHb0UqSfTtJG1+Aq
	 ObomytI1zabX5AglEg7dMqZr02m+wkjdJhsbGrofTqLg+ljtuRKNVCJtwq+5IUlhMIomb
	 ELPNjA87nARnJwkcADUjXuMxgEi5vo0Tsk7UoW93GqPJXOu9gTo5/r3qkpCLZQ6UleQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=RVC6jis1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.4
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010004.outbound.protection.outlook.com [52.103.2.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3929606A325
	for <dm-devel@lists.linux.dev>; Tue,  1 Dec 2026 12:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3929606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=RVC6jis1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=apO8R/AgKHZvmiWXnSSP7ST2eN3QSNwDnWeeri03EWy2Y6HCYzDvPKMfrihbjXvIu1ta8SchiPL8g9AzabUSR8CUinAhD92ytvJPDLHWy8eQdqpRqVggFh3IU5tnvrjFBktp0YMH9mPGRCDDQvAnKiQu52z+/IXTZ+60Itp+oZ4ZailYT1kC/N/tQcuZnO8Mm+NIv29uPIhrxWdIHrRKkWGDBVEjil1+qACIklEmKH9IgO9lFE0RVDgQYXcwMSgXHpenq00OiqtJKjnp4Y1I5CZ8SvkKpX77I5CjxyHitX+VYZ1kBIDyZRGyoSbAAd9wfIdi55ABaK3PNLAZNmZdYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=jjUP/hfr24ILbXr6O79YUcezzG/rBEsTLukSX+S6+nY=;
 b=Ee1U3gvLbEMBR9ZmtOB1pXrTQesIj3iIXOnIJS1BYYHtRnNXDmq2koSFHqYw5V4M8NjqjajipThVSHYvQYDW8RxazK1Vc0AWcG7noeio1r+9i00cnx8VRqbdkMuaSe1H5ruED/Hc0i+xK1XWR1fEKO5qL1mUzYhiiJpkrjmTfxo6ZANccYnUykMUxB5F4Mq6zYqeRIiseTNjp3pp9fmBLcSHLVM+DRcS8DfkswLBz21NRLRJGslFgyYqcUnHixsE9KPLeSaVyIIaUcUFin60u1IMPdvFfCH7FedIcSXrya9SxD653FGH4XIhulLU8zu1bmKyzZ7UxmNPVlHJuEuhjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jjUP/hfr24ILbXr6O79YUcezzG/rBEsTLukSX+S6+nY=;
 b=RVC6jis1taVatL9AYHO9IFGijd2yM8Ah661xkP14G2DsY1o2C4u1adbol3yIDDuboD6iBFxHxQeRRyHtpImFQ9yNILhvT1ExAsAOjLPFccU7f6eOQ6PKHouUZsxKDFgvM1Bjg+FZNCuYyx/A71Ju7VbOHJHensnbkk7FeoY+GNEUj+FoUh/3sPglbDW4H9zw1aEWaUOfEuTn8pdaRg2k5zNTX9tM3LzH65wq5P/iXQViB8IzihwBhPYNQmVsDxpLl4G1BRcMInljynyG9rBia0s2LK3KQ5e3cw7rJQogEQ2nRwUMpyY8ZA9CLBsWeec8w3ALTc4Bi0gBawVizgHjtQ==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by IA1PR05MB11273.namprd05.prod.outlook.com (2603:10b6:208:5ab::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:15:05 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 12:15:05 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Damien Le Moal <dlemoal@kernel.org>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Hannes
 Reinecke <hare@suse.de>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH 3/3] dm zoned: handle labels that are not NUL-terminated
Thread-Topic: [PATCH 3/3] dm zoned: handle labels that are not NUL-terminated
Thread-Index: AQHdgYKcPCvpofJmakaY47Ypidq0og==
Date: Tue, 1 Dec 2026 12:15:05 +0000
Message-ID: <20261201121502.229596-1-x-professor@outlook.com>
References: <20261201105558.117053-1-x-professor@outlook.com>
 <20261201105625.117301-1-x-professor@outlook.com>
 <3f39a119-bbb2-40ed-8107-a20f8ea87fd9@kernel.org>
In-Reply-To: <3f39a119-bbb2-40ed-8107-a20f8ea87fd9@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|IA1PR05MB11273:EE_
x-ms-office365-filtering-correlation-id: eebcac11-bea0-4d0d-6b43-08df4fa4bba9
x-microsoft-antispam:
 BCL:0;ARA:14566002|41001999006|51005399006|22091999003|24121999003|15080799012|12121999013|24021099003|8060799015|8062599012|31061999003|19110799012|4140399003|38102599003|25010399006|3412199025|440099028|102099032|26121999007|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?Mzlmei82U0NiUnlXenB3SWJwSUpVV01nV1p6OVVrOHhQWEU5a2N5emFicmxW?=
 =?utf-8?B?TGFRK0xwV2ZiN0NlNmVvaGtrUVFRMUMxd05paEpHR2s3SUYwdTZiUDJ2dHpx?=
 =?utf-8?B?cEtLSmVwSXNEWWM3d2dRUXd3K2dVd3kxcVVGdGFkbzBUUVoydlZoUGo3WkxQ?=
 =?utf-8?B?RDh3Y0t5UXF1cVlHaExPdDlqdFZ1NEdaNExUZU5CcWx5T24zUXQvWTh1Z3lo?=
 =?utf-8?B?ZXdSc1dPZ3JyTlRHc0J1Y09QejI1djBsVkdMdTF1UFJPb1h4NnA2MEtTSkNv?=
 =?utf-8?B?L1BZK0dob1RORmlDRkNIYjl1QmRsZlVxVi9wSzNTQ2ltN3NDSlR5bGZJSStn?=
 =?utf-8?B?NDFIVUt6QzZ3SlpBRjVFVkhMeXVKYUZYNm9IOFFuUmJaakYvZ1RLaDl2Vjhu?=
 =?utf-8?B?YkpmMFlXZjlMYnBxWDA0eTR4NktKSEdqd2RnblFMcDhnZE9xYzNWZjdYWG8y?=
 =?utf-8?B?b0Z6VWFXMTVoRVladDhLZmFRNzNUZk9iTnpBQU04aUxpWEEvYnRFSEViaXYr?=
 =?utf-8?B?Y0R5QkRFVWZmVk9ubGFNRkxrcTR3dGMwQW81MG1DRHB1eEJhajJRRmFVU1ps?=
 =?utf-8?B?OXI4QUMweWZxZDF2SHdhbndoQTJuUEcyM20rR202bDVxNWxVTXlBTjNpNGFH?=
 =?utf-8?B?RXdyV1FIQkNHNFIrcHhUQmpUQVcxM25SSnhudXB6eWI0S2YvNzIyK0FTSG5r?=
 =?utf-8?B?akl1eE1Selc4RlpJWGNkUHdOb091c213MHl1WEhlMVVnVFRCQkE5YWtPMk43?=
 =?utf-8?B?MFZhVVY5Znl4cy9jWGtKaGhYN3hLM2UwcTRPSk5maFo4UEFyT1hQL21OVi83?=
 =?utf-8?B?THF4WkI4T1hFYmJSdW5Wa21ZcDJiazBSNzROajBBVUQ3VU05M2VUK2F4OHRK?=
 =?utf-8?B?QTE2eDdHQWNRaTJqdnUrSXh2ZmFFRU82RlExRjJiTE91VDhrVzdmeTYvSTN1?=
 =?utf-8?B?dGNaQU9POEs4MnNnbkU3OC9yREN0Kzd4U3VMRVJxNHN5WFBiZXV1RDhBVlZV?=
 =?utf-8?B?bmxuVms4M1Z6SU5GQ1pHcG1xSi9BNHJWR2lWZEt5dXdnOUdVQ3lUNGZScjlR?=
 =?utf-8?B?Mmd6NGdsNW4xa3dyTTFudTJzV0FxOUNQN3p2bmxodDJqTzl2ZEtGejFGSjMr?=
 =?utf-8?B?Vkx4NGg2K2U5L0xTQ0ZMTGNSaVlRVjBUQlV0WVZheFA1TThLR1JHSEh3N0lt?=
 =?utf-8?B?d0xBUzVMbjR0MzY3eGxvZ2tLSEZReXllNkVWcnUyVmJDN1BrT0lyVkpLTktw?=
 =?utf-8?B?WkptUFFtN0dNYzZEZlpIVVFmbXh5T0kwRmtOMG1yZkp3eU91ZFpyZVl1TGRa?=
 =?utf-8?B?WlVmUVZuK1EvYVpDZlJFWEJLU3k5bEVhc0d3SlVucWVNUVYvbS9sV1pEc2U1?=
 =?utf-8?B?MjZJd2UrWlhxQjFHYmVFUUhWS3FCNnRodFZCRVZlWW1GcVJ3WVRjaDhPT3NL?=
 =?utf-8?B?YWpTV0ZCTUdsVHFtK2IwUGwyK253Z0xyV3hoZk94cEYvTk9RUTNyZlI0NFpi?=
 =?utf-8?Q?2oDI7XZYdLUDLNADPPBCwvMz9XV?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SlBPVWF0dVpwKzkxNzB2VWY1eG56Ylh1VE9lSThHeHFzblhtVTlhK05TbVh3?=
 =?utf-8?B?U0NMbG9YczJ3cS90Q2xGSFFhZ25SaEtUWSt2ZmNBaTh5MmVDM2t5T1BlQlM0?=
 =?utf-8?B?eWd4SUpGYVVxK2N3Y3ZYZnA1cTN5azRXQk5RVjNhb2R0bE5USGNHSWtpeGhk?=
 =?utf-8?B?MWZGNndtLzhaTzBDMHUraUtBWXlibytzMnR5N2JnTHJPOEpxS1ozWTlrK0hH?=
 =?utf-8?B?cHhGSGozSktIUW04bTIrU05QMU1YbFJtejdQZUlaVWpFbHVoeWNmU1htRktS?=
 =?utf-8?B?cis5UjZLRnVWMGMzZDBZWTlTVkJLcG5qNjZCRTlkSnpscFJvb0thbGRiR0ZT?=
 =?utf-8?B?UW1jNkdSUkNBdWd4ZWQ2LzFMM0N4NndubXlGWVlwbFVLK3hHeTAzZFpIZENm?=
 =?utf-8?B?OHNYSmhiVE92Ky8wMFJVd1pndG5kbzBTSkExbFdZNTdURjVKdEZqUnFDSjlN?=
 =?utf-8?B?bnFpamdzMmw0WUVCbXNMREhad1ExNUwySEF3bVhLQnBwOUt1ZTlkUzVFdkpM?=
 =?utf-8?B?RXlOU04rU3RQOW9BZ2NSUEd2cnNyTUZHT0pIODRnanlQQnRrcWdtVUtmTjhq?=
 =?utf-8?B?Q2dDNXlkSlN6L0pqcUlaZEZ2cnlnQ0M4bjVONFp5S0dSQTRKOVlWcVJrbXEv?=
 =?utf-8?B?cDJzeVFvZ0ROclBRcUVic1JQVlg0dDcwaEF5ck82VEdUM09ZWitTN3JjMzk0?=
 =?utf-8?B?UWgxWXJyTnRuSkRKazg2cmUrZFVJamRtYndjbkFMSFM4dlNJYXk3RFJuelVG?=
 =?utf-8?B?Y1JyYW1pbFlGcjdyMXJmMVYrdGVCL21mdFQ5WnZpUjBHektsZGUrMWVqUXBG?=
 =?utf-8?B?M1NUSnowV1VaSFJyS1BNMUR4QlRjUWE4ZUVxU1IxL2lSM2k0WWs2djJEMG5v?=
 =?utf-8?B?d2I1UC9lUjBxVzhSVVIwSXlJQ3FTbU5Jcm5OdWRIZjZnQnVkSnkzeHVhdG5v?=
 =?utf-8?B?K3VoM3pqUWhQS200VFVzdEpyampvenN1cjk3UktaTUppaHU3bzdXbEpWSnhs?=
 =?utf-8?B?TWtJTTBEWXIyUERxYVJ6aWxObGZwamhsSjhxZkI3cXpocTJRdkRRb1VUZGxm?=
 =?utf-8?B?WjJXLzFyQU9mS0g2SlVwSlZTeHphSm9aNUhiR3VKVGRwbnNZZS9rYnRnK0hB?=
 =?utf-8?B?LzRza2c2YTFzUXFHdE83czkwU0QwTU9OY3Bva0NMWVhCUGJYbzkvMzV4TEht?=
 =?utf-8?B?WHdNWkRPcjY0eGZnK2dyd2NhVk5nRGVibngxOG5SblRoY3NwdlNoSkRIckhu?=
 =?utf-8?B?bXlLWlBJb3hhdFVPRDVIbFhMRldrZlNuSi9JR1J2VEIwQVR4dmhEYi80aW5I?=
 =?utf-8?B?TndWNmdISXRPcnp0OW9vb0FlM2FXRlZRai9qeGF4eklmODdvN2ZhRm5LRkli?=
 =?utf-8?B?QlprMVordkQ3cEhhcWdaU28ybDFHS3RMdDYxNlV5ZHpkaVp6MEttL244UEJa?=
 =?utf-8?B?d2JwbUxsYmI2MFBrZ3J2eml3RVBKZ3o0bkMwWTdEMERPSmE0ZUFGQVFOaVIz?=
 =?utf-8?B?M3U1Sk14SW5aem5SVGIzNjlyL3NXVlQ0dmd5bG5TSGFFUEN0T1dBTUVtMi9N?=
 =?utf-8?B?UWNuKy8wc3VGc2hBMWJrQ2NlRVdKSmx3SDU5NmhyQVlSOTVDeGpiQTZmZ2I1?=
 =?utf-8?B?OFFsdXFkVS95RGNIOCtSdFVkdVhsZzFzUUl3dUhGeXVmdlBnT1JNalpMeG91?=
 =?utf-8?B?aHZONC9jdHRraFNSa1VERFRQL0NqeEw3Uk02NndyWjNYTCtzM3d5TXZuRElR?=
 =?utf-8?B?WVJybkJlZElzSlZwN0JXQmVYV0s4eTJzS002NFMxc0krVUNQRmVsdCszTjcw?=
 =?utf-8?B?VWdkVHduRVpCY3VsUWdUSXk4SXRxZzdNNTNHRkVrN2Z3NnFKK0hadFhuVUdt?=
 =?utf-8?Q?qt8Ew/Dx4rGkN?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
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
X-MS-Exchange-CrossTenant-Network-Message-Id: eebcac11-bea0-4d0d-6b43-08df4fa4bba9
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 12:15:05.1345
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR05MB11273

SGkgRGFtaWVuLAoKT24gMTIvMS8yNiAyMDowNiwgRGFtaWVuIExlIE1vYWwgd3JvdGU6Cj4+IC0J
Y2hhcgkJCWxhYmVsW0JERVZOQU1FX1NJWkVdOwo+PiArCWNoYXIJCQlsYWJlbFtCREVWTkFNRV9T
SVpFICsgMV07Cj4KPiBUaGlzIGFsb25lIGRvZXMgbm90IGd1YXJhbnRlZSB0aGF0IHRoZSBsYWJl
bCBpcyBOVUwgdGVybWluYXRlZCBlaXRoZXIuIFdobyBzYXlzCj4gdGhhdCB0aGlzIHdhcyB3cml0
dGVuIHdpdGggZG16YWRtIG9yIHRoYXQgYSBjaG5hZ2UgaW4gZG16YWRtIGludHJvZHVjZXMgYSBi
dWc/Cj4gU28gdGhlIHN0cmxlbigpIGNhbGwgYmVsb3cgY2FuIHN0aWxsIGNyYXNoLgoKem1kIGlz
IGt6YWxsb2MnZWQgYW5kIG9ubHkgMzIgYnl0ZXMgYXJlIGNvcGllZCBpbnRvIHRoZSBsYWJlbCwg
c28gdGhlCmxhc3QgYnl0ZSBzdGF5cyAwIGFuZCBzdHJsZW4oKSBpcyBmaW5lLgoKQnV0IHlvdSdy
ZSByaWdodCBhYm91dCBkbXphZG0sIHdoYXQgSSB3cm90ZSBpbiB0aGUgY29tbWl0IG1lc3NhZ2Ug
aXMKd3JvbmcuIEZvciB0aGUgZGVmYXVsdCBsYWJlbCwgMi4wLjAgdG8gMi4xLjMgZG8KCglzcHJp
bnRmKGRldi0+bGFiZWwsICJkbXotJXMiLCBkZXYtPmJkZXZbMF0ubmFtZSk7CgpzbyBpZiB0aGUg
ZGV2aWNlIG5hbWUgaGFzIDI4IG9yIG1vcmUgY2hhcmFjdGVycywgdGhlcmUgaXMgbm8gTlVMIGlu
IHRoZQozMiBieXRlcyBvbiBkaXNrLCBhbmQgbG9hZGluZyB0aGUgdm9sdW1lIGhpdHMgdGhpcyBj
cmFzaC4gKElmIGRtemFkbSBpcwpidWlsdCB3aXRoIF9GT1JUSUZZX1NPVVJDRSwgaXQgYWJvcnRz
IGluc3RlYWQuKQoKPiBTbyBpbiBhZGRpdGlvbiB0byB0aGlzIGNoYW5nZSwgd2Ugc2hvdWxkIGNo
ZWNrIHRoYXQgdGhlIGxhYmVsIGhhcyBhIHRlcm1pbmF0aW5nCj4gTlVMIGNoYXJhY3RlciBhbmQg
cmVqZWN0IHRoZSBkZXZpY2UgYXMgYnJva2VuIG90aGVyd2lzZS4KCkFncmVlZC4gVGhhdCBhbHNv
IHJlamVjdHMgdGhlIHZvbHVtZXMgYWJvdmUsIGJ1dCB0aGV5IHNob3VsZCBiZSByYXJlCmFuZCBk
bXphZG0gMi4yLjAgb3IgbGF0ZXIgY2FuIHJlbGFiZWwgdGhlbS4gSSdsbCBhZGQgdGhlIGNoZWNr
IGluIHYyLApmaXggdGhlIGNvbW1pdCBtZXNzYWdlIGFuZCBkcm9wIHRoZSBleHRyYSBieXRlLCB3
aGljaCBpc24ndCBuZWVkZWQgdGhlbi4KClRoYW5rcywKWWluZ2ppZQo=
