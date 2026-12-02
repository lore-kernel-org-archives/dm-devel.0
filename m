Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229105;
	b=X97o1UyMimBssPRMjp9PBTAlgEkY3YLb1Us+t0ednoHt89ubmwwgrUpDhzAqCRLD6fcN
	 +e9b6Z7n6PcCyWrycZIijB9akWvBift3ry8oVHykuB3g8y4iq7ihOHng6NkpcXJeaoXo/
	 vkhfRhtMJReAony6UZA97i6RiRLgCU18btz1qgX+X7H4dWai2nkRYLIMlOamkr6LBoTB+
	 FHdi2cfLtD5/9/o//o8iSSOPDdUaQ9Y06NN9JnWNmVB0MSeyrDwDkuVV9vQnbjTYH0u9L
	 114D+35Yg1UytL/1p+zUt7ytwq3hHtzbjsdOtjbyvcECY/oiJV3aTnfEP/7l/6MVanA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229105;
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
	bh=bOFnEAiKdBmFIkCBEGXF21Lkh2YUYBoV9/dR31XeiY4=;
	b=y3byBCnNMWVz6KuqpXB0zaOhYXLimJPDACmfS+SE9TWHIKBd9eDVWKdSciP0o7RZcUKN
	 TT1t4PQq4/lrVLb7Vyb+Z3y9WXe/tJnkdn8p4rMVkpOad2fPixpI9wdW0J9WzaaGAY6nb
	 XcIiC7/bDHaofO++MrJRgECxCEaqNug3iW8k/qGrzA+KtGq6osFktVzlpxzi4cQ3pzX/y
	 qErl/hY0cH0mHG8Zk3r4MycvnDG4QuO8AG0rJ55T40b3EvWRZ0v+4sbAsT/duIjQTdFRB
	 jDTQT16lqzEqPA1lL3+Zu0YQH48J/g8X6Q9nXal2YAXKjI/yhY1IzJh18my6SDqwMgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=aFcNQEvZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.0
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazolkn19010000.outbound.protection.outlook.com [52.103.20.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2EF606A329
	for <dm-devel@lists.linux.dev>; Wed,  2 Dec 2026 16:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A2EF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=aFcNQEvZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j0XqKdhWP/UwYmx3YSaPLposT4Z3FlbaKgtpYzLEt/IwYTRWkPHYobt8W7gj1u6+pzZtM8k02rplHgj6cYlN058iZRX0M7AXIk5uv0CYQaIe6RP2j8kxqfpRY1Xskkp4M5oUL7kW8428PFTPJlNp3PwK5AVXAr8U3Dd4DqbgtKabIBsKRYW6I8BuAvSrKs139BHBJsJuUEnEekArU0OvCk+hg+HNag/coqNQVNFOSNEyfTYx1w4Cd1Op/MsLNwQzN10YhhlDfG1YYmalEzUppfITwkj2HMwZ5fCa5a4A4Tff+Peq4k2qea6ncgFlHATPzfB0sVpea9PmrordLlVc2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=bOFnEAiKdBmFIkCBEGXF21Lkh2YUYBoV9/dR31XeiY4=;
 b=kBGwJ8CC/97cJP9LJDhxRVmflBm/+f/tJAbZk2P3QQGGeerilbhfzo/jcmPOlupFMWKP9yrfJvRt6YJT+JcIVkHh7s8hViYAo3J9rn0JOQwRuIqIc0oSHUDWTJ0PCUUrnL308s/nfTdRCbAwa7QrSu5J096c7ACqsGpbL/FXGBq2FcSkZo2QCdYp11erJFOiSD/JUG2WfJNpYIqdIvp0sCtBpIHBtBzP5FSTm6MwYUgI8GL8/1GkhL+ZnH/hb+a9BFqm6hLXilNfuSX2CpZrIVRHH+1RKaVBFi1ufniryY5DjUu4Ojz9/2GDwkqdXUpLumto2zZxX0cthStZXvP2IQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bOFnEAiKdBmFIkCBEGXF21Lkh2YUYBoV9/dR31XeiY4=;
 b=aFcNQEvZ+BwWde0UxOhXj5NFV0db76kpVqtzzkf4rh4uOIuPLizsTm4sfo5eBKt0H6GsfX9D0MDzQ2eJA6zxkzrzOdBTG3KaVWIiFJEMUiy7MQp9D8FsjROFhtovm5pJxCZtWKbGxue0AmByGUkO7GAmJnHDGbGis8n6JCFUYUxknst5fPQ/Ovq6kEMIpVRVdRqFvbFNASYFWxVlTkhJpzNBipx4KOhZY+L6kJIiDTgFKzi7+GMLFnOV3sbW/o+jjfW0SUIadvPEvO6/hw9xBOtp5JJvM/6g3sv9sywpuUteOAEZRkMrWJJq90faWRzRWpvo2oE+3AS34elfONpSgg==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by SN7PR05MB7632.namprd05.prod.outlook.com (2603:10b6:806:10f::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 16:31:40 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:31:40 +0000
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
Date: Wed, 2 Dec 2026 16:31:40 +0000
Message-ID: <20261202163137.843291-1-x-professor@outlook.com>
References: <20261201105558.117053-1-x-professor@outlook.com>
 <20261201105625.117301-1-x-professor@outlook.com>
 <3f39a119-bbb2-40ed-8107-a20f8ea87fd9@kernel.org>
 <20261201121502.229596-1-x-professor@outlook.com>
 <bd0bb336-a8f8-42dc-863e-1432e1107572@kernel.org>
In-Reply-To: <bd0bb336-a8f8-42dc-863e-1432e1107572@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|SN7PR05MB7632:EE_
x-ms-office365-filtering-correlation-id: 319e8ffb-42de-42ff-2600-08df5091be6e
x-microsoft-antispam:
 BCL:0;ARA:14566002|24121999003|22091999003|15080799012|24021099003|12121999013|38102599003|4140399003|25010399006|19110799012|8060799015|8062599012|31061999003|41001999006|51005399006|40105399003|26121999007|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?utf-8?B?SVdIS3FvY3BQbXFNL0lLNkhVS240K2Y4TDhVZG9vb1ZyNmJocU4zemUxeXo3?=
 =?utf-8?B?YnBnbWFqcHBLam1BcmFmQTRZNFgxUXM2YktYUFBsN0pWVkl3cUxGQ01VYjI5?=
 =?utf-8?B?TzhvbWpxL3lvdVhrZDBJd1BESWdqQ0RHL2J6c2Ixa21nTmxNVk1iSnBGSy9o?=
 =?utf-8?B?bVgxYm9tUHFKampnV3FqRFVTb3RJbWtlaWtpV0JCdTlQaHNvTTQ4anNnL0FM?=
 =?utf-8?B?MHJwZzRCVktBWGNGdHhTZzQvK0xSSVE2djI3MWIvbitnNVlvZHdGK0pWd2VB?=
 =?utf-8?B?UnBGVzBlQnlxM3hJQUVTOURNN1lpNjNOUTQ5V091dFltWGFKbW5EZ3NWeGlY?=
 =?utf-8?B?aUljemIzRkQ0NHN4QUNCZllLZjlCYk5rcnk1QVkyTkYwaTBkZjYrNWY1cmk2?=
 =?utf-8?B?ck9KeUpHclo3c0xDT0pBWEp4ZnhtM24vcnNWR0x3L2lIZHNhQktiVWpqalhC?=
 =?utf-8?B?ek13WEJsaDJKZkp1MGJ0bDRiWS9NWVgwcWt3ZWxkd2taWjBKWnNzSi9DdVk0?=
 =?utf-8?B?WFJ3TENZa3hObjliOGwveUk0aExLQW1xaVdxT1BOY29BVWJkNXRJVVo2S2w0?=
 =?utf-8?B?cUE3bzVHMDF1eC9uZXg1ZGZsSmFlcVBLblgvRHZwZ1kvbjVzRUVEZ1FoK28y?=
 =?utf-8?B?L3lzQ0plNE9BT0c2UjJBSVZwQVA0Sld2U2NIbFNpWHVoVlRaM01oWkdrS08z?=
 =?utf-8?B?M1FIOCtNQWR0Ni9uVS9tWkVGWnpmaFBpSm1ZZWFSby94eDMzR2NYWU1ZMk81?=
 =?utf-8?B?VmpSK3pzVUlRbkM2aURMYjhyOVJGWkRLaTZtZlhNOUZVMWUrZXJOV3UxalpR?=
 =?utf-8?B?bVlYOTRxd2dpSVBpRnNranExckNKN0ZBNngybkxQaGRIVHp1SVR4TU1OK2RX?=
 =?utf-8?B?SkhVdjg0L0RJMWcvZjQ0U3FpekpaOXZCVE5QdGphZ3h5MnV3Qi9YaU9OY0Mx?=
 =?utf-8?B?VWgvS0FsdFBLeW5velpMV0hZbms5MGFJUm9ZSTFCZkhXMHEzOEZld0l1V2ZF?=
 =?utf-8?B?NENxcE5UZG4zc0xCcXU1V09jKzJYMGhEaU5QdzhkUGs4RHlxYmZSbGNjMHJC?=
 =?utf-8?B?VVRvY1pUUDFLS1RubHVpWXlsdDJ2QWc4SGZsazBWdUhSNlhnM2VxMkNidnp3?=
 =?utf-8?B?dWZJOW9hNnp2ZkxLSDBsK0lqTUduZ0h5MC9Vb1o2NFI5SjFoT2VTZFpnZkgy?=
 =?utf-8?B?THdNVW9oMkMwYjN6VkpDaTE2bURCTDJvMkt1VFRzdUxYZUdxcHdyajRGUUxY?=
 =?utf-8?B?YzRzLzFkL1dvSkpSNFhOQkFOU3NjaFVMaWNEaUNsVHFkRTRPUUtjWXdreVpl?=
 =?utf-8?B?OXcrRlp1OSt1dzBMOTJSbmtPVjYxaG82REJ6clZHNHlrV3JTbUlzazY1a3dU?=
 =?utf-8?B?bEpLZTRSRExmVHN1eGsrTzJxdENpQVVaYjlJWmlIYjhYcVZ0N0MrUmFrY2tr?=
 =?utf-8?B?dXcxWERVODk1c1locjdCKzN5blFpODFqRnlvM2lOejFrYmxFaEJ3ejBucSti?=
 =?utf-8?Q?vDmVPA3mHvZEr2SfOA7DWsUd+dd?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RDEvc1BIRGhPTlhaYzJnTlZZSEhUbUx1Y0VhL2pMYVhPZDZYMS9PTUlXZm5v?=
 =?utf-8?B?QnA0UURuNVRValVuamVKSi9CeHZSQ1dldnJ6bjFsb2FlR1lGbVJCRlRJakh4?=
 =?utf-8?B?TFUvWHgwV0hGWGlsWU45bmVVMDljN3JyTmdKUHl5RFhnQTNlTmp1ZEljOVRG?=
 =?utf-8?B?RWZ0MzJ5RXI5R1Vyd0JjaWcrM1JtbXBCOGxJWVhGV1p3QS9iU1krTE9Tb3ZJ?=
 =?utf-8?B?aTdTajNXeUREV0F2Mk0xWjZCU3oyTkU2VGJsZEFlc3VZM1FRV20vSCs0QXJL?=
 =?utf-8?B?cHRZY04zZFEzSGZIQnl2djdXK1lDWkRlY3lDMndkQnFLWGRQRnhReUxnb0di?=
 =?utf-8?B?eFBMNlUyZWtRUTJ2NVRHY0FNc0RXYUNlcGxHRmdVZjJYclQwSFV3amRMdDBi?=
 =?utf-8?B?N2VjVDVTMjc0dGtxSWs4K2gzQllPdFRDQitJUTFOKzAwRzk1UTR5TVdoZHF2?=
 =?utf-8?B?aTQwdXJaRUI2SEQ0ajVUYzlsU3FORnV2MXJ5UUJxZlZJMElKMTloaUVmbWZx?=
 =?utf-8?B?M2tJTXhMMGVYRlMxdExudGI2R25NR0dHVFpMUDNBOW1wbmdFdE9sUEhiMDZT?=
 =?utf-8?B?anJMYnV2cW50TXVQYkVrNjc3RmJYS3ZqM0JpVjZtWDZsU2FwUWFadnNzQml1?=
 =?utf-8?B?RXhzd1p4ekJka1EvRFFGcGVxck96czk0cUlMTnV2S2xpcnd3NVJJQnl4RWU5?=
 =?utf-8?B?N25mdzRXdVNaK2lBN3Y3MjNOWGVhNlFVMG1SMks1dTEvaG1EZTF3bHBxNUdM?=
 =?utf-8?B?NEJyRndZeSsva2I4alpFQzVVanlob0F1cHoxdFVvS25HaVgwUFNoNlc5QnhP?=
 =?utf-8?B?MjBaOTBxM2F2dzREYjVCTm11SERDUCs4aGdIQzJzZ2VaVE1XUG1DZFlud0V6?=
 =?utf-8?B?TDBweExHeXhOSVVCRnlHU1V0bmIxS0lWbndqS2hqeTQzT1phS0l0ZlBETFZp?=
 =?utf-8?B?RFR2T3Q5T0tXVEhCTW45T2lra0tmazZFYmNyOGRQbklpRkpuZEdFeGNWSFA4?=
 =?utf-8?B?QXFBUVA0TWp1UWxqZHZXYWorbVQwTTluWUJRY0d0OFkzUkhIN01NaDg4SzhO?=
 =?utf-8?B?bHoxUUJpMTFHcXBOclBUOFpvczFudm5ibmZMTnc0Y3E4NXhLU0NDaEJQRGhC?=
 =?utf-8?B?dmpxUis2VFdyLys3VUF4cW9CdkxpWE84RGtUYURkZ3lWQzJ0S2l2MWFRcGFS?=
 =?utf-8?B?NGlML1JpTHlRRVBMUmJkZVhSVmZOY3ZlSDNOcTFjT01JZEtZZnZrTlppanNL?=
 =?utf-8?B?Mkg0L24vcWNMbEptWGZ3TC9STCs0YWVKTjdSdlJ1b0EwTmF2MEV2SWpMM01x?=
 =?utf-8?B?bEQxRFovMW1UekEweW5nZi8wVSt5RW9vTXd6aUVHODU4K3Zmc243aDN3eXRz?=
 =?utf-8?B?YzRsV2FvYlI2dUdBUjJ0K2pXbFRBd0NidGZWNnlQMVJkaVNqdU1ZYzhaZkl1?=
 =?utf-8?B?aU9kd2M3RWtYdlJxUWZWTDRJcDYzMUJMa0xjQ0FnUXdaTGV4UElTQ0hiczht?=
 =?utf-8?B?V2dTZ2RDSVUxZ3FwZkRFRlFRZFNENzQ0bFJVUVhxc215Z3lhN0VRNXVuR1Nv?=
 =?utf-8?B?bDk0Y1ViZ3FrdEVwTDVJanJLTUNlU1FRMHVtVk95NzQ0TlEwM1B1UFVFNmRP?=
 =?utf-8?B?dXk2MWxuY2lxaFpZdml5SUxDK3ZKZTA1dGRWR0dFNjgyNUE0VWVDZFphTXp3?=
 =?utf-8?B?RGR0aW91dk0rSTVpdjB2cVpCUXF2bzJKWXF1Nkp1Y0dHVHdQazFtNVZPUXVu?=
 =?utf-8?B?em5TSHV0SXM4STNqMGFGeHlxTlJBektyOUduR2N5aXlGUUc1RUdid256K3h2?=
 =?utf-8?B?NXcvOU9PZHZQTjZ6UzZDRUF3TVN4YzhQaEpJQTdPVk5BaTlZeVlGTTJhRFdX?=
 =?utf-8?Q?msF58ASivIfgy?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 319e8ffb-42de-42ff-2600-08df5091be6e
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 16:31:40.4936
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR05MB7632

SGkgRGFtaWVuLAoKT24gMTIvMi8yNiAxNDo1MywgRGFtaWVuIExlIE1vYWwgd3JvdGU6Cj4gTm8s
IEkgdGhpbmsgdGhlIGV4dHJhIGJ5dGUgaXMgc3RpbGwgbmVlZGVkIHRvIGJlIGFibGUgdG8gaG9u
b3IgYSBkZXZpY2UgbmFtZSB1cAo+IHRvIEJERVZOQU1FX1NJWkUgd2l0aCBhIE5VTCB0ZXJtaW5h
dGluZyBjaGFyYWN0ZXIuIFRoYXQgbmVlZHMgdG8gc3RheS4KCk9LLCBidXQgdGhlbiBJJ20gbm90
IHN1cmUgdGhlIGNoZWNrIGlzIHN0aWxsIHdhbnRlZC4gIFdpdGggdGhlIGV4dHJhCmJ5dGUsIGEg
bGFiZWwgdGhhdCB1c2VzIGFsbCAzMiBieXRlcyBpcyBOVUwtdGVybWluYXRlZCBpbiB6bWQtPmxh
YmVsLApzbyBpdCBjYW4gYmUgc3VwcG9ydGVkLiAgSWYgbGFiZWxzIHdpdGhvdXQgYSBOVUwgaW4g
dGhlIDMyIGJ5dGVzIG9uCmRpc2sgYXJlIHJlamVjdGVkLCBhIGxhYmVsIGhhcyBhdCBtb3N0IDMx
IGNoYXJhY3RlcnMsIGFuZCB0aGUgZXh0cmEKYnl0ZSBpcyBuZXZlciB1c2VkLgoKU28gd2hpY2gg
ZG8geW91IHByZWZlcj8KCjEpIEFjY2VwdCBzdWNoIGxhYmVsczoga2VlcCB0aGUgZXh0cmEgYnl0
ZSwgYW5kIHByaW50IGF0IG1vc3QgMzIKICAgY2hhcmFjdGVycyBvZiB0aGUgbGFiZWwgcmVhZCBm
cm9tIGRpc2ssIGFzIGluIHYxLiAgVm9sdW1lcyBjcmVhdGVkCiAgIGJ5IGRtemFkbSAyLjAuMCB0
byAyLjEuMyB3aXRoIGxvbmcgZGV2aWNlIG5hbWVzIGNhbiBzdGlsbCBiZSBsb2FkZWQuCgoyKSBS
ZWplY3QgdGhlbTogYWRkIHRoZSBjaGVjay4gIFRoZXNlIHZvbHVtZXMgdGhlbiBoYXZlIHRvIGJl
CiAgIHJlbGFiZWxlZCB3aXRoIGRtemFkbSAyLjIuMCBvciBsYXRlci4gIFRoZSBleHRyYSBieXRl
IGRvZXNuJ3QgaHVydCwKICAgYnV0IGl0IGlzbid0IG5lZWRlZC4KCkknbSBmaW5lIHdpdGggZWl0
aGVyLCBhbmQgd2lsbCBkbyB2MiBhY2NvcmRpbmdseS4KCjEvMyBhbmQgMi8zIGRvbid0IGRlcGVu
ZCBvbiB0aGlzIHBhdGNoLCBpbiBjYXNlIHRoZXkgY2FuIGdvIGluIGZpcnN0LgoKVGhhbmtzLApZ
aW5namllCg==
