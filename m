Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122567;
	b=rSQsmU+67vH5FiZk2DscutTxuCvU7Rsx+KF+ebOuonj13pGMmUYlVkZ1aPfRWVgBLkGj
	 EvmB2NyHXoQzKlnC/wsAgVJ402kOYB5BLWA19O2LPrPR8cizmZFVgC7G2GeE+5BicBAWG
	 dRCNJHnhDOPg9XJnZw2qk1GrUZcvtDezDYMWFLjWU2qwudVI4VQcQ2O500tUztWc2bGmh
	 ocDWB0/HNHeuMf/jdHTUxtM5cuWw7ipFvmXfnWjuc8oDNTEc6SEmKyzu09EdDnyziGvfZ
	 m2mEjzkmxUnnxYMFe5CCFgshPh0EwcAY8CGhHWwgTxN2JvzNqD00Aq80xog7zUqRO7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122567;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=e+23wiusalFKQrXS0+TEIC7eAJxxnYPoxBNxrQMDRXo=;
	b=EA7QZP3fcWUB6UKh+u4wCN/+ybI/OKBi2Oz55qCgf5usID5IF1s917YSQXy8tN5c2mUf
	 uL1UDwICM1SQ0TBcERMYGY5gcR8kNX+uxEFr6c4yWrlrmaUEoXObDLm7g7c2zuhNn1kmW
	 OYb7lXNT0eYWT+N0uDtFLBz+4DeHCn6ziFk4IwuXrvK53Hk91wBDYIuG3M/yfrgbDZd5I
	 eIgCul4IMI+nyYOKVuHAg3DSqd/Sgg7dtCo4ZRjXzEv+0Yz6eXivobsJK1MhMKYXJC0VY
	 59wEeoYUrAVj1aocZdT98zTGDsPeDS9IHXi6JyktJEyMPJD44Izkvn0xf7ttagCx7rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ghwD9NFB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.53
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazolkn19012053.outbound.protection.outlook.com [52.103.2.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC81606A336
	for <dm-devel@lists.linux.dev>; Tue,  1 Dec 2026 10:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC81606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ghwD9NFB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QoGd7LWDc5G6IzwLi7tmVCX2Z9fZJ/4tbfLC42LVbto7U9Oy767B8jfUYnEery/5c89ZhYsTsPekrUVaYPEDaLRONgwvIA/ZQcrmOIuSAE8skcsRzvd5WshQjSm1z6V/yJVz8L64EvDD1bMZiWCvZ1m+m+SIur2i5O6qTWJG6JYeAr0p/qbH+oOKUoI2ngbtvJXA4tzCvwRDrlLbyWrSplHLnIg0avVbIDGLQTx+LK4otDY+6d8/IF+lCSWcrnmEG2qvKZTVmoKMd1p0ajCqtxuZSClB8zIE03yML5VPJQOg2q7PHD4i75CEV93wDZ6gSRTzKwLk5AxqlFVwl2kSQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=e+23wiusalFKQrXS0+TEIC7eAJxxnYPoxBNxrQMDRXo=;
 b=IXWaNseSKCDa9zNH5gLBjb4+3xQoPapM5wPJ0pfaltNPS3cehX8enXsh3FRvzMN5bUCQMICOfEFALO4YelvbpqF8eIwimbNGUqYCH5xDe4vPEAlq3vR54ISgosCwVtrZIUv8lAhWpZX1IXQvxTHITYLgqKxi3VmNu5Y3KzlO0w+k4YkoUBNUcStv39IW564RZ9M6P7r+L8aZarJeK2Addk+zD79ISQRd2lDe1QFCw1pfLaWbx2cTmBV++aIYzJmqU7hRSOmp2rxiX2kUpWNyhXsfbpVwAhLznYRRIWVvOWyWemyMjgk1Nl+En+37ZJksSSTtCL1Km7pF4d0yjDXUgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e+23wiusalFKQrXS0+TEIC7eAJxxnYPoxBNxrQMDRXo=;
 b=ghwD9NFBXbs3PAlvpstgRas2E0GQgxo3uksAoaheh7rn1nfXccFiD7UV9XlA2XPAl8RNRMaLF6Y8YddHJpXE24gSy+/bjH1BM45No4xDxevo+kafqPnrFXw8N4YZDf9mhH3jhga0ZxYTodNMdqNJi6GOABx/bGP5lSUQMjGuDD1kUOWzg5Bdt9xXLI2vxN5yuU6RwAptOVT0OvfaaHEDjJPdJ3sKoS0wCvzDUBW8UFgdBvFcAPl9OdzUy9FjfQMC66H5NcbhOviODRg1pIcWCDiTAx/RRQokdwsbykxW+Kh3JAn70fdUfyKxAnJ9WBt8Q7THpS8gRESnT797OtI2pQ==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by DS6PR05MB356047.namprd05.prod.outlook.com (2603:10b6:8:529::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 10:56:03 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 10:56:03 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski
	<bmarzins@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Damien Le Moal
	<dlemoal@kernel.org>, Hannes Reinecke <hare@suse.de>, Yingjie Wang
	<x-professor@outlook.com>
Subject: [PATCH 0/3] dm zoned: fix the validation of the superblocks
Thread-Topic: [PATCH 0/3] dm zoned: fix the validation of the superblocks
Thread-Index: AQHdgYKOwGqgCWicUEaVnat4u1seOg==
Date: Tue, 1 Dec 2026 10:56:03 +0000
Message-ID: <20261201105558.117053-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|DS6PR05MB356047:EE_
x-ms-office365-filtering-correlation-id: 08c7db41-1377-4e71-0597-08df4f99b156
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|22091999003|24021099003|24121999003|12121999013|8022599003|25010399006|38102599003|31061999003|19110799012|8060799015|8062599012|41001999006|26121999007|3071699003|30101999006|102099032|3412199025|440099028|1710799026;
x-microsoft-antispam-message-info:
 =?utf-8?B?eGl1ZEozOXozSHR6VVpTRFN0d3hMTitOL3BOWGhwT0hXbSsrdXZJZXBHbWU4?=
 =?utf-8?B?SXlpcERwOUpDeC8xOTRqYXlZNnNYSkQyaUhRTzdMdW5FR2R5c2dJY3pKTDd1?=
 =?utf-8?B?cjZsYUovbTRzU0piRS9vOXVNQmp5RlExZ0h6d3NPSk9vQkw2cmp4a0t1SjdR?=
 =?utf-8?B?YXRvZnkyNlBvNFlHSTVwdWI5Qm80ZnZGMDhaS3hxbGJYYXcwbUhIYXNLeTVi?=
 =?utf-8?B?UmthNWY0bloydklxS1l3YktaNzdtUDdybmZkNUQ4cW1vdXhycmlydURHL0gr?=
 =?utf-8?B?eUx1M2lYL2lkK0twcmJoRERnNmJzQ2NOZFQyMzRVaHBlRVZiUTNwVTVNRkJX?=
 =?utf-8?B?czRTekEwVks5cDdzdHlqcTArSFh5ZFpza00yUThHTk9NdDR5TkxEUjFhQW5V?=
 =?utf-8?B?U0pUM243aUFwcDdrMlVlQ1M5SGxKN0ZZU0N2R041emhxbnlIbUQ2Y3J0N0hF?=
 =?utf-8?B?S2RjTVpvY1hDRjlTL0ppM2ZCS2thckNNcC84SmpDRmtpZFdqZWJoSnNxK2Fh?=
 =?utf-8?B?ekRGOFNUT0wwYjVSWHpwRnpTVnIySVhqNkxvdnBZUGlIRWVydFVOR2hvR0lm?=
 =?utf-8?B?bFpqRlZzZ0R2STgvdHZ0WTdOVm9vZS9QdXFBM0wrMktCRE1hSk9DWEFSL0E0?=
 =?utf-8?B?RTlqVXZyK3JlQk0ra0l3azQvcytNTWMxN1FhMzRHbWVoRUhRV3YrSnl4K3du?=
 =?utf-8?B?TW5DMkZVTG9IRzBWV2hoSVE0VFV6ZE9ZUlRaV083YnQ5aHF1c0dra3YxM2Yy?=
 =?utf-8?B?UVNXbEJnU25zY1FmTnNudEwxN2VYS3ZmRW1qZG9BUkkxbzQ5V3V2bTlXSktn?=
 =?utf-8?B?aEZwL1llSFVWMzJZRUY5QnRydGo1NUdvSzdTdXdPZXplTlVLZjJXWFRvUmVU?=
 =?utf-8?B?Wk16SUErQXJxaTEvcnhsd294NER6MzZPbkJLYU5RR3Ztd3RRWWs2UEhMOVp5?=
 =?utf-8?B?MVFKeHAzZkYvOUc2ZFhCNUlXYXBNNUdDK2NBNE9aRzBIc0diRG42MEx1QldU?=
 =?utf-8?B?MURYYW1ZajBUZUxoKzFxYUNSb3RRSWsxSGxGdy8yNWZkbnlrbDdXOUFSNHJW?=
 =?utf-8?B?V1lDR0RJczBlWGdOTVlENm5GaVROZXdQdWV4djUwUjhwZEVsODlnUWZCdUdU?=
 =?utf-8?B?eE52dThTMnRlQmJFOUY5TytJakVkN3AwcjBPN3JpMmJMbXlGMlNndjRDZ3ZB?=
 =?utf-8?B?K2l5SlBSVlBYR1c2M1NSVUtQRUFDQ1BWRjhZZjRZbXhJb3RXQkRHcXo0R1hZ?=
 =?utf-8?B?U0Z1azVUdStYTGtyVlhvS3FZMit3MUdDN2JaaUV0d3UvVThmbHE3c1lHdWYx?=
 =?utf-8?B?VU1jUU13UncvZUxkaUxGQkc1WVhqSVRwdFlGU2IzazFmMXpST3luTzQveVdj?=
 =?utf-8?B?Z3NZK2NuclVFY0ltbjdYWXpielkvM1BWL2lxWXhVZEhpS1o1eVJ0VTZVeXhT?=
 =?utf-8?B?QzZpQ0FPTVo2dk42aXp6ZExZSDM1cWRta2pKalpEZUFndzJ5WVlZczZIakpC?=
 =?utf-8?B?SU9DUUN0THBnSGxKc1JBTHN1MlI2U04xREk2UlQwcnl2TEZMSDBzUzNmcHdv?=
 =?utf-8?Q?5WsDCisGT94qKf/064F3DGayI=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RUplcU54eTRsUlNXMFNMMnNYaE9rVm9TL3o1TVJsVkRCRC8zeStzVDBabkdL?=
 =?utf-8?B?aUg4M1JhcUUwRHk4b2VVS3lhcG5vM2RpNmkzNS8vekRIQlgwWGwrZ3cweStt?=
 =?utf-8?B?eFhCd3FMSWE1NUl2S3dHcm8wckF3Ym9UWVVZei9ZY2lEL3FGU0ZhbkJBUk9P?=
 =?utf-8?B?M2FTY0htcTM0by9FdWdNanN5dGRpdG9naE9Ma3RGWTRXWnFHbGN1MVpvSk9U?=
 =?utf-8?B?M1p3TktlMDdkVXJuWXNJWmFPU1dleXpqTlpNTVpVaVlBSGQ3RHUxVXR3dlRK?=
 =?utf-8?B?aDdQMXNuQnJlWG9pNHZMSjhsQVFHZDVwR0RMQmhaYjVDMGpXckFLYkViNWJy?=
 =?utf-8?B?Y0RwZ3Fyc1hjdDFVblhaT3BnaDRscC9aTFpGUDZGN0phMkl6bTRGeVQ2QW45?=
 =?utf-8?B?clBZK1FVVSs3SGZDSjRrSEtCWkhwRXUzNWtsOUtydEVSblBBNkRrNmd2Z3Bt?=
 =?utf-8?B?bXQrdWFCRGQxeFFBODNXSlc0cW5wUlZWd1lFZ2MrU1FObnFUZXE2S05sdTQz?=
 =?utf-8?B?K1N6ZUNqSXVFMmVlbHYwK0N0Q3U3dDN1cE5FTzlCQzBSUmdaQnJqYVBLV2E1?=
 =?utf-8?B?bXNvY0s4c1QvUS85SGpzZTR1N3FGRlJtTC9pUnhySmp2bVBHQ2U0UndTSU1Z?=
 =?utf-8?B?bDk4SVBIY05ESDhVall1OURwSmV6MVNOUHdYeFJBU0tDWDZyOEpGUkpRT05Q?=
 =?utf-8?B?WWVPcGtaYnRXSzg3bXdoRXBIRFd1MlNJSnNHTE04eWRHZHkvZHJGdE1NUUNy?=
 =?utf-8?B?a0JpeHVLbTQvU1FXZWFPWHduQW9Ddjc5M0s3bXgrbk1iaHAwMU9WV20yS2xW?=
 =?utf-8?B?SDZFS09YazBWVFVsNy9vRHY4MGNTcmIvV29UeGt6N1ZJVFhzbHQvQTlieVRq?=
 =?utf-8?B?c1cyTUtHM0gyNTdPOGhVdFpqeDBYQnJzZ0pTYVUwbXF2R3hRcHJYbUtqOTdz?=
 =?utf-8?B?cmh6SjUrMksrQVFxVDB5QXBjQS94U3VyOGtlNWVMY0M5RjZzZFNiSk8xUmVF?=
 =?utf-8?B?dUYydjNmZGo5azFBQUd1WEFnSDJHaExrVzlodXJqaU9LcnN1bi9DZ1liK1BT?=
 =?utf-8?B?MVpmSmVPMDFUUHUvYUtZaEJIdlh4ZDBRTHFwTDZDS3J3S1p3MnlmYjRKTjNa?=
 =?utf-8?B?emlHUFRwWTJmek0vNWZJS1ptU21GaWhXQm44RTVRNHR4TzhkRTdiVHZtSmsr?=
 =?utf-8?B?U3NFaGkwSnZIQWlpOUUwZmhBYmlGSDUyalNNMUxISGs2Qkd4TUc1TEpHMTNT?=
 =?utf-8?B?K29uRG1EZGNZZ0E2amtISEQxeTFxLytyak95MUl1SEsvSjBiWXZ2RUJOR0Zw?=
 =?utf-8?B?VXF3T01yRERkeW9hL29QeDNGdzNxZ3ZIQXRxdmYzZlI0aFpoNEtNSHF0cEtF?=
 =?utf-8?B?dEdvV2lqME9rSk9jOGkvN1dRUHUyUThXNjhvUTlycktNanJjTHhQTVlBeGlP?=
 =?utf-8?B?VWNoVmxXNkdIQU16Wk50UlBPU1FIbExKaUg2YjNxcEVUTk5qMXBaazlNZ0w0?=
 =?utf-8?B?SGYrSVVXR0VVclByK0Z2cHZ1cy95am1wYjZDUXN4RnZjOForQmRuUXVLOXp3?=
 =?utf-8?B?Zmg3dTQ2L0RpOVMwUEo3T1NpYXBMZHpwY3FqMXZqSFZGSWZhdDZnZ3RGY0dW?=
 =?utf-8?B?STBjZmQzTTdJajVzRUJ0VXZqTHpzQ3VwV05VOUhxbU1MM3A5bEhkOUFhN0tz?=
 =?utf-8?B?ZXBDQXU0ZEFMRnppeE9lM3dYM3JlUmN0UW1lNUtWRE9ib2ZiR3NlSnh1RzV1?=
 =?utf-8?B?YWFmR3ZXa0lMdU16NTdNVjRHMFNwYmFuay9JcmN5MjNvRGZDb2ZHdEt1djBt?=
 =?utf-8?B?WkE5cFZhUjI4VjZKbHBHMnMrOG94ek16S0ZQWVh2NFcwTXdJUlRHcHJnU3k5?=
 =?utf-8?Q?G6cbm5npjatL2?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 08c7db41-1377-4e71-0597-08df4f99b156
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 10:56:03.3323
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR05MB356047

UGF0Y2ggMSBmaXhlcyBkbXpfY2hlY2tfc2IoKSBjaGFuZ2luZyB0aGUgbWV0YWRhdGEgdmVyc2lv
biwgVVVJRHMgYW5kCmxhYmVsIGJlZm9yZSBpdCBrbm93cyB0aGF0IHRoZSBzdXBlcmJsb2NrIGlz
IHZhbGlkLiAgQW4gaW52YWxpZApzZWNvbmRhcnkgc3VwZXJibG9jayBjYW4gdGhlcmVieSBtYWtl
IHRoZSB2b2x1bWUgdW51c2FibGUuCgpQYXRjaCAyIGFkZHMgdGhlIG1pc3NpbmcgY2hlY2tzIG9m
IHRoZSBtZXRhZGF0YSBsYXlvdXQuICBXaXRob3V0IHRoZW0sIGEKc3VwZXJibG9jayB3aXRoIGlu
Y29uc2lzdGVudCBzaXplcyBjYW4gcmVzdWx0IGluIGFuIG91dC1vZi1ib3VuZHMgd3JpdGUKd2hl
biB0aGUgdGFibGUgaXMgbG9hZGVkLCBhbmQgaW4gbWV0YWRhdGEgYmVpbmcgd3JpdHRlbiBvdmVy
IGRhdGEuCgpQYXRjaCAzIGZpeGVzIGEgY3Jhc2ggaWYgdGhlIGxhYmVsIGlzIG5vdCBOVUwtdGVy
bWluYXRlZC4KClRlc3RlZCB3aXRoIEtBU0FOIG9uIG51bGxfYmxrIGRldmljZXMsIGluY2x1ZGlu
ZyBmYXVsdCBpbmplY3Rpb24sIGEKMzItYml0IGtlcm5lbCwgYW5kIHZvbHVtZXMgZm9ybWF0dGVk
IHdpdGggYWxsIGRtemFkbSByZWxlYXNlcy4gIEFsbCBvZgp0aGVzZSBwcm9ibGVtcyB3ZXJlIHJl
cHJvZHVjZWQgd2l0aG91dCB0aGUgc2VyaWVzIGFuZCBhcmUgZ29uZSB3aXRoIGl0LgoKWWluZ2pp
ZSBXYW5nICgzKToKICBkbSB6b25lZDogZG8gbm90IHVwZGF0ZSBtZXRhZGF0YSBzdGF0ZSBmcm9t
IGFuIGludmFsaWQgc3VwZXJibG9jawogIGRtIHpvbmVkOiB2YWxpZGF0ZSB0aGUgbWV0YWRhdGEg
bGF5b3V0IGluIHRoZSBzdXBlcmJsb2NrCiAgZG0gem9uZWQ6IGhhbmRsZSBsYWJlbHMgdGhhdCBh
cmUgbm90IE5VTC10ZXJtaW5hdGVkCgogZHJpdmVycy9tZC9kbS16b25lZC1tZXRhZGF0YS5jIHwg
NjQgKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDQ1
IGluc2VydGlvbnMoKyksIDE5IGRlbGV0aW9ucygtKQoKCmJhc2UtY29tbWl0OiAyZWU3OGU5NmNh
MTg5NGNiZmUwMGVmZjFlNGZmMjRhOTMyMTUzMzdmCi0tIAoyLjQzLjAKCg==
