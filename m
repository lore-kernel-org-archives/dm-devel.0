Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122581;
	b=FfqhBfSfs1HUZM7zZCOia1bycpOvd3tKYInxquG8mmbihY0dDC7csR5s6tGbjsw6/lLr
	 mraDXLuSgBg0wyUkZ0oITxXeiki9I9BKgWoJM5UbKaFPQ45XX3jkTLD5Q9filu3tHF4Rs
	 zgx403tfUMTshSMCJEQhGjOIZ10vYr1DSTG7W4KaxHQMqDjemRhJ+B2tB4P7fYaeH7Ceg
	 1ebEcEG8uphvmyxXwAnGIXJ+bdclGqgsVSptTg1L2j+E65AH33Kr9/F31BOZRCcz7Qp4H
	 NtemAJfjwrAJmdcY4MpRusWtsIqJEfulMawn8gcoZ0XcAiyt19HsaIpVfDIcyyeTMCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122581;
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
	bh=xWayANr7n3dFpWCE5Ai3skonC11u+Xyfccbs4QmzBTw=;
	b=sKyyomcWIPET3Xxl3Egkrf8gmffiy7iPKEUQUOGHHhNkOELSH3ynPkryJmRS8Z0LRT2U
	 eZVFrfQ8P9lbwtWl41lvr7+gYw8WtMnJj4TqnQumfr41E2eezSShfjAZ0ktp3FyMctHuV
	 atlxEugwjLgnS2AR2VqRJVl1MCG8MGKI+tZBPbJFy2kp14ZZuumcDZ8xsi4eS32Py98+C
	 WIZvDGYHMBcyl2vz6KJNrLET4/qDZ7S5KWU6oD9BREFjbuKr8aRL1Z6PZeG5bKlDixjwK
	 CViR7rpfDooI6ewsIdmqzrXhkQWJZ8M5V829U+en8FWBA9b5lf+zOrkQMO7A+Bs1Fng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dkeFUTbp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.3
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010003.outbound.protection.outlook.com [52.103.2.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1133D606A320
	for <dm-devel@lists.linux.dev>; Tue,  1 Dec 2026 10:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1133D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dkeFUTbp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FBXM/dw86EGVeS3Aje1Ta14tPxp9iyKMqQdi8bQoNz+dX1ljGZMedgdvytOAipF6uXw0pzUJEwXgL5z04c5ZO81fsiBKC72+5TsYHaXM+mmxT3kBLywkKDjN/3lA9+btkU4ReA8tHK61R35yxIqpZZCjXrKweaqecGOhIMf/if1qqryG49U1m+z7wNjRco8FeFPNzouztsxIUfGUVPEMl6KVIZaJk4Jy32XEL6Rx2tm0XuRcyXbUcA/InJJmTZUvDjRtgW66U3yaMbga0UtTxrvNk4TnZfOVerIM5/vouMhHmua36H3gl31AdRL4UEa9z+XKWtV3IuMDUMkb3xijPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=xWayANr7n3dFpWCE5Ai3skonC11u+Xyfccbs4QmzBTw=;
 b=FR49JPjNjVuN1hlWzNaJHUBmTRjOm8MxLQ05ZPnEcRMGgSFjeDMs4wlXXeHP6wDrlzueENolCi4579L5VG3Cj9WfWey4JN8s7Orx7MzJBV+1XEGQ/Hx9EGOolyqVWGlMYRDbfI35TCbL35w+0H6C7yMA7GdWFp6NhyOm6mD87kf8aAF2Xm3mA7F4jzP6CpnxgF4jdZR19jX5878sUGXmyttJk/Dvxc6J4dGcs8AQnu/1iWF5cPgzNSPffXqkbOZtq8+pDI43/eHbDn5MBN/+wTMtgn4wmh3U2xS0WQyU2vDup5GSzOTvhVT49O3HuTGrPZDjVCZx5iEQ9+wxB+DRng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xWayANr7n3dFpWCE5Ai3skonC11u+Xyfccbs4QmzBTw=;
 b=dkeFUTbpJcMt0PQ8QuGwe4pynhF9Nqjj74sbmf+qUV7muHiUtPeK9BHzQgY9Y+k+17dvs6cMePMNPEDW/b7k9G3FX7mVL3yZ6oN4yWnX8lL1b8Jub3AztvTV9iT3klQ+VcQ2soirfF5HKjS1mHcjg+e/sZ1dMfBf+SEydGMYiii8otlXRBjq29s3NKgnf7CgHfiFFYtxBDwuy239qK19qZ/cdlL5UysqyO3XJyqPs2HAd/yNiUSmbt1ruIvS3FALYNsPjr90tvPNeWJq2JOF8S3UeAOQ3rLEWZ3ILihZi30niD/afOxoz+VI4yLhAOTvIMz/KYOSU7P6lHlJhQItEg==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by DS6PR05MB356047.namprd05.prod.outlook.com (2603:10b6:8:529::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 10:56:19 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 10:56:19 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski
	<bmarzins@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Damien Le Moal
	<dlemoal@kernel.org>, Hannes Reinecke <hare@suse.de>, Yingjie Wang
	<x-professor@outlook.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH 2/3] dm zoned: validate the metadata layout in the superblock
Thread-Topic: [PATCH 2/3] dm zoned: validate the metadata layout in the
 superblock
Thread-Index: AQHdgYKY4IQ8QQ33eE2KqmfpNQbpBQ==
Date: Tue, 1 Dec 2026 10:56:19 +0000
Message-ID: <20261201105617.117226-1-x-professor@outlook.com>
References: <20261201105558.117053-1-x-professor@outlook.com>
In-Reply-To: <20261201105558.117053-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|DS6PR05MB356047:EE_
x-ms-office365-filtering-correlation-id: 35974d10-a2ae-466a-a4a6-08df4f99bab5
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|22091999003|24021099003|24121999003|12121999013|4140399003|25010399006|38102599003|31061999003|19110799012|8060799015|8062599012|41001999006|51005399006|40105399003|26121999007|102099032|3412199025|440099028|1710799026;
x-microsoft-antispam-message-info:
 =?utf-8?B?bCt0TFlaYitaZTMzWUpweHcrcVRSQmkwbUhkczVoeEgyeElLekJyNVRjejlT?=
 =?utf-8?B?aldrS0Z6QVhFQWx1TkduMTc4REMvU3pJRXl4bDZEYUl2Q1hqTEdwYXhac0ZL?=
 =?utf-8?B?eU1FNXpIeG5PNGZxbGZPSkdZZ2s5di9rUVdxWlBxaG9SYmhJMy9JQklBWXRU?=
 =?utf-8?B?SUZ0YkxaM3NWMW1FRjRvT1lSaCt5Z3VHblVpUzBHd2V4TE5GWXlGbXpLeWJn?=
 =?utf-8?B?am1KLy9BUzJZWlUvbGZlaURORUluU2J4dHJYUE1RVTdHNEQxVnJqK0JoQng3?=
 =?utf-8?B?R25MOHphKzZwRm5aQnJJOHJ1YWpaWVBTMk1CTHZ2ZmlRc1ZHdGFXOWg4Wkk4?=
 =?utf-8?B?Uk9KdmhUTHpkMUczSUdHcURiWmlISjlrL3BpMGhiV1pUN2hRWGZlY2JodGor?=
 =?utf-8?B?N1kzeDhoOTFyWU91RWEzMnluNGQvaXl6eUJrYk9ZWUc5dDdpMGlBRWttYUx3?=
 =?utf-8?B?WmZSWlRJTG14VFJUR3Nodml0SDRnSjJ5dXQrbnFSWVRQT01jdUpVNUROY1lD?=
 =?utf-8?B?c0U5ZDFzeVg0bFJuSi9hSmIxOWdyblE2NWJGNXVpaXFxREg4NlNGQlJia0lN?=
 =?utf-8?B?eUN5dTZuT2NnL1NEVWtpbGhnZUs1a2NEdHpVTU9TcFhXc3ZQQkN0ZkxCZ29U?=
 =?utf-8?B?NGhId3hsbVFhT01zRUNaazVUdzA1cDUzWnFOR29oSDYzV1ZxRjJ5MmhRdkh3?=
 =?utf-8?B?RFJuYXhZSldqN1BWTVZna3VTY3VtQjg1WGVYRmkrRjFyV1l5RzI4MmpKM1V6?=
 =?utf-8?B?UlE0VWFrRXQ1WFpVV0tSZFk4NGdDeHRHZEJ6S0tGSUw3eFExTGtGSHdaWGlT?=
 =?utf-8?B?UHBPN0tCZW11dnpjYkNUM3hJSkoxdEp6cEZUd2ZtNCs3VWpUT1hIWFh5TTFq?=
 =?utf-8?B?RFZrMFQvQmsrYWQ2bHhXdnluQjV2SUsyVTNsTDNZdXUrc25uOVhCd051MDNV?=
 =?utf-8?B?ZHd1QWF2ZCtESnFxNTZIdDhMUFlyMlZReTF3V3pGdklUaXA3OUdyWVhjOTVt?=
 =?utf-8?B?Q2FGTERGajBNNisyekJPTFlLeG42b3NHM3FUVGJaRnpwVEVMTXZIUWg5YkFO?=
 =?utf-8?B?KytzcXdFZ28vTnJBaFVSSjNQWlZONVJtT2dHSHVibkJIS2pMQU9nUEJScGFw?=
 =?utf-8?B?T2VUZDRuSUVybE1DMTFYNFNna0tnYUFmc3U2NHF2TnAxVk1rRUhiNzNwem9x?=
 =?utf-8?B?cTV6a3B0WlZvTXNZK1ZxZGhXdXN2QU52S1FhbU1JbXV5b3BXVEp5dUFQWVpW?=
 =?utf-8?B?VWxOY1daUUNXN2RpU0hKbHBGaVhEdktRZC9pNkFPL1pId3hPcWlTbXdWWjcy?=
 =?utf-8?B?UVB6U25VNllrOTcxc1FNNzBaM21wcTFLYy9CZ0VOQ0QyM1NUcWNsNFNLL1VE?=
 =?utf-8?B?T21pTDBHc0ZCeExWN3NmVy93RlJYR25CM20zaVliYVZ5NFY0bmxmcTZPbllM?=
 =?utf-8?B?aHlWUG1qT3lUMHlJSkRNV0RBU2twYjRGSXUxblhpTG5wNDlsQ0xyZVZoM3di?=
 =?utf-8?B?eEk0Tmd6WWVlVGY3L0UyeVc5NzB3S0ZKeStCOElESHFMdklKdHRwRTJraXFt?=
 =?utf-8?B?eUhIUT09?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UnJyekdnaG5OYlBpeXpRWGh3R3BMVy8wMldrMlFheE9PTE5wVVlHZURSaHpy?=
 =?utf-8?B?aGVwenovU3hSOCttaGFFR2Z4L3FxaHRCOXVyakJZNkdsZ3NwVFV1R1VQamJl?=
 =?utf-8?B?dWFJZ3RONDZlY1VFTEdhUnJoTjgrQTU0Z2FWUUxBZnhpOFVUa05YZVo3bm5D?=
 =?utf-8?B?aTFqMWpzaU9BTzMxVjJSY2s0QjBENEhsZERiZ3g0Mlg5Y0pCV3pzVm04Z0xF?=
 =?utf-8?B?U2g0TnVGQ0MzRVplalgvQ21FZTVTeWM1dlhQV3h5UDRFeEY2NmozZlVXTXBZ?=
 =?utf-8?B?a3JqQVVDT1ZnTndjY24rVjZVWjZDYVBHaVpVcy9od3Ryd0VCZ0NwNm0raEpG?=
 =?utf-8?B?aDhsVVlrQU5la1dBa25PN0tZbWRyendxSjZrb0tzT3dhNVlSNU12M01ZaEVq?=
 =?utf-8?B?V1d1MjdWMDBrZEFyOGxoRHU3clNMeU5NeVRIc2RhbysxekNPc3o2VXQ4bmZn?=
 =?utf-8?B?RHdTS1k4Rjd1TmphNGpEQWtKL0FSOTZsTWNHY1FkVG5oSU0zeFdGQWxoM2Vq?=
 =?utf-8?B?OWFCNkFzZGw2dUIvWUFFT1k4Y0MrYVNTNUZnbTh4SldUUmFnQkV0WldRS1Zt?=
 =?utf-8?B?QVVBL0QwckJCZHB0RjN3N1lCRnJIaEdLTVFJaUVDWURzNlVvN2JsMEdVY2px?=
 =?utf-8?B?VThSSTR2bkhBS2xOeTZlUEZNbS9KOGM4eG5yVFNvZnRVWThCbk9pUTBjcDFZ?=
 =?utf-8?B?SkZJajkweHNkK2ZsTDNqbS9aRWhDdW9ncjBmZ1ZpcjBDUjk1Q3QyUDM1aWdq?=
 =?utf-8?B?eTkxZk1pNDBlemJyTm02WXdtME1UazFLS2ZUZXpDVVFTWExtT3hSVkljUUdn?=
 =?utf-8?B?eUI0d1VxYTNyemkyeEtyNWRlTTBsK01yUWJWK21aMDZjbWZjdERUQ1hzeGZK?=
 =?utf-8?B?NFdpRWNveTlJY0R2RFBiTkNuaTk4OTlkTFl5OHlub0ZnVk5YQW1UMU5TOXF4?=
 =?utf-8?B?WXhMbjlPVUN6Ums1MndWYzZqRjgzdmdPRGt1YWp6Rlk5d0lZT3I5UkxheC9U?=
 =?utf-8?B?V0NvRCs0eVdNM05NZGhGY3FPQWdxdHdNdjg1UkdHMUxuNzAvRCtzU0NzcE56?=
 =?utf-8?B?emczVC9WNTRSUkp4SUFzNEZuSUVjdkpmT2dJeWlOWUpCdC82UWRyQjJaT3N3?=
 =?utf-8?B?VWRvOTFlTSt2cDVKTWwycnZENFBHRnA5TTFheVdFSWpiRHFGaTZ6QTl1L1VQ?=
 =?utf-8?B?bnVmWTc3NjZsU3FoSktSSEZ3SzB4VitOZFdBeFBtU2tuMGMvUEdhNEQrYkJC?=
 =?utf-8?B?bmZ6VWdYU3cxVXJQRytJYmVJUEJCb0JzQjJKTS9PWVVSbjU3MDB2cUQwMGJB?=
 =?utf-8?B?amhpdHlaOVovQ29rMXIrWnRvNmRFQitvV25STzRDeUVZeGtHTWR4aDRkR01s?=
 =?utf-8?B?bGlFczZjV3FDOXdaV2lqQzRQTk5YQllBUExXQjNKRllCTTd6MXF3Zm53MVpu?=
 =?utf-8?B?MjcyOE9yMkdVR2s5aG1KUFk2RExBSHB2by94TFRCRW1QK05FNXo2d0dsN3NX?=
 =?utf-8?B?T3FTWk1zSmI2RDRadGZLQjdudUZPN25PNVJSMUlLaDRJdjNqVEFIYjRFeDdX?=
 =?utf-8?B?Vk45V0JJb2NYdXBNd1I3TUNqQjl1K1VTUEFtTVNuUTc1ckJjbCthNWpKc1Q1?=
 =?utf-8?B?MXdMR1cwaDk4UGtXRHpiT1lpSE5KcVB4QlRtRWJkUlFiTFBRaGMyeE5kWXFY?=
 =?utf-8?B?eGIzZ2lLMCtrbXlUdGZxZ3E0akdSN1ZkUXpWMUtTdTJsK3BzT3VKcnFXZEly?=
 =?utf-8?B?Y01RUW5xUTdGcnhhOFY4UTM2eW9KelBVdklsL09VRHVjbnJXUzJWbmxEMktm?=
 =?utf-8?B?bTJVcGtqRkhsQnBKdG50UVN4Qk1TeFdDZnJEK1dqcDdzYVQyWDI3aDlFY3VY?=
 =?utf-8?Q?ufI2660cpyzUS?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 35974d10-a2ae-466a-a4a6-08df4f99bab5
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 10:56:19.0309
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR05MB356047

ZG16X2NoZWNrX3NiKCkgZG9lcyBub3QgY2hlY2sgYWxsIHRoZSBzdXBlcmJsb2NrIGZpZWxkcyB0
aGF0IGRlc2NyaWJlCnRoZSBtZXRhZGF0YSBsYXlvdXQ6CgogLSBucl9tYXBfYmxvY2tzIGlzIHVz
ZWQgdG8gYWxsb2NhdGUgem1kLT5tYXBfbWJsa1tdLCB3aGljaAogICBkbXpfbG9hZF9tYXBwaW5n
KCkgdGhlbiBmaWxscyBhY2NvcmRpbmcgdG8gbnJfY2h1bmtzLiAgSWYgdGhlcmUgYXJlCiAgIG5v
dCBlbm91Z2ggbWFwcGluZyBibG9ja3MgZm9yIG5yX2NodW5rcywgaXQgd3JpdGVzIHBhc3QgdGhl
IGVuZCBvZgogICB0aGUgYXJyYXk6CgogICAgIEJVRzogS0FTQU46IHNsYWItb3V0LW9mLWJvdW5k
cyBpbiBkbXpfY3RyX21ldGFkYXRhCiAgICAgV3JpdGUgb2Ygc2l6ZSA4CgogLSBucl9iaXRtYXBf
YmxvY2tzIGlzIG5vdCB1c2VkIHRvIGxvY2F0ZSB0aGUgYml0bWFwIG9mIGEgem9uZS4KICAgZG16
X2dldF9iaXRtYXAoKSBhc3N1bWVzIHRoYXQgdGhlcmUgaXMgYSBiaXRtYXAgZm9yIGV2ZXJ5IHpv
bmUuCiAgIFRoaXMgaXMgbm90IHRoZSBjYXNlIGlmIHRoZSBkZXZpY2UgaGFzIGdyb3duIHNpbmNl
IGl0IHdhcyBmb3JtYXR0ZWQuCiAgIFRoZSBiaXRtYXBzIG9mIHRoZSBuZXcgem9uZXMgYXJlIG5v
dCBwYXJ0IG9mIHRoZSBtZXRhZGF0YSBzZXRzIHRoZW4sCiAgIGFuZCB0aGUgZGF0YSBpbiB0aGVz
ZSB6b25lcyBjYW4gYmUgbG9zdCBhZnRlciBhIHNldCB3YXMgcmVjb3ZlcmVkLgoKIC0gVGhlIG1h
cHBpbmcgYW5kIGJpdG1hcCBibG9ja3MgbWF5IGV4Y2VlZCBucl9tZXRhX2Jsb2Nrcywgc28gdGhh
dAogICBtZXRhZGF0YSBhY2Nlc3NlcyBnbyBwYXN0IHRoZSBlbmQgb2YgdGhlIG1ldGFkYXRhIHNl
dC4gIFRoaXMgY2FuCiAgIG92ZXJ3cml0ZSB0aGUgZGF0YSBvZiBvdGhlciBjaHVua3MuCgogLSBu
cl9yZXNlcnZlZF9zZXEgaXMgY2hlY2tlZCBhZ2FpbnN0IHRoZSBudW1iZXIgb2Ygem9uZXMgdGhh
dCByZW1haW4KICAgYWZ0ZXIgc3VidHJhY3Rpbmcgb25lIG1ldGFkYXRhIHNldCwgYnV0IG5yX2Rh
dGFfem9uZXMgaXMgY2FsY3VsYXRlZAogICBieSBzdWJ0cmFjdGluZyBib3RoIHNldHMuICBUaGUg
cmVzdWx0IGNhbiB1bmRlcmZsb3csIHdoaWNoIGRlZmVhdHMKICAgdGhlIGNoZWNrIG9mIG5yX2No
dW5rcy4KCkFkZCB0aGUgbWlzc2luZyBjaGVja3MuICBkbXphZG0gY3JlYXRlcyBvbmUgYml0bWFw
IGZvciBldmVyeSB6b25lLAppbmNsdWRpbmcgbWV0YWRhdGEsIHJlYWQtb25seSBhbmQgb2ZmbGlu
ZSB6b25lcywgc28gdGhhdCB2b2x1bWVzIGl0CmZvcm1hdHRlZCBhcmUgbm90IGFmZmVjdGVkIHVu
bGVzcyB0aGUgZGV2aWNlIGhhcyBncm93bi4KCkZpeGVzOiAzYjFhOTRjODhiNzkgKCJkbSB6b25l
ZDogZHJpdmUtbWFuYWdlZCB6b25lZCBibG9jayBkZXZpY2UgdGFyZ2V0IikKQ2M6IHN0YWJsZUB2
Z2VyLmtlcm5lbC5vcmcKU2lnbmVkLW9mZi1ieTogWWluZ2ppZSBXYW5nIDx4LXByb2Zlc3NvckBv
dXRsb29rLmNvbT4KLS0tCiBkcml2ZXJzL21kL2RtLXpvbmVkLW1ldGFkYXRhLmMgfCAyMiArKysr
KysrKysrKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgMjEgaW5zZXJ0aW9ucygrKSwgMSBk
ZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbWQvZG0tem9uZWQtbWV0YWRhdGEuYyBi
L2RyaXZlcnMvbWQvZG0tem9uZWQtbWV0YWRhdGEuYwppbmRleCBhNmI4MzcyMDEwZDguLjY0ZTBl
ZGFhMDA0NCAxMDA2NDQKLS0tIGEvZHJpdmVycy9tZC9kbS16b25lZC1tZXRhZGF0YS5jCisrKyBi
L2RyaXZlcnMvbWQvZG0tem9uZWQtbWV0YWRhdGEuYwpAQCAtMTA3OSw3ICsxMDc5LDggQEAgc3Rh
dGljIGludCBkbXpfY2hlY2tfc2Ioc3RydWN0IGRtel9tZXRhZGF0YSAqem1kLCBzdHJ1Y3QgZG16
X3NiICpkc2IsCiAJfQogCiAJaWYgKCFsZTMyX3RvX2NwdShzYi0+bnJfcmVzZXJ2ZWRfc2VxKSB8
fAotCSAgICBsZTMyX3RvX2NwdShzYi0+bnJfcmVzZXJ2ZWRfc2VxKSA+PSAoem1kLT5ucl91c2Vh
YmxlX3pvbmVzIC0gbnJfbWV0YV96b25lcykpIHsKKwkgICAgbnJfbWV0YV96b25lcyAqIDJVTEwg
KyBsZTMyX3RvX2NwdShzYi0+bnJfcmVzZXJ2ZWRfc2VxKSA+PQorCSAgICB6bWQtPm5yX3VzZWFi
bGVfem9uZXMpIHsKIAkJZG16X2Rldl9lcnIoZGV2LCAiSW52YWxpZCBudW1iZXIgb2YgcmVzZXJ2
ZWQgc2VxdWVudGlhbCB6b25lcyIpOwogCQlyZXR1cm4gLUVOWElPOwogCX0KQEAgLTEwOTIsNiAr
MTA5MywyNSBAQCBzdGF0aWMgaW50IGRtel9jaGVja19zYihzdHJ1Y3QgZG16X21ldGFkYXRhICp6
bWQsIHN0cnVjdCBkbXpfc2IgKmRzYiwKIAkJcmV0dXJuIC1FTlhJTzsKIAl9CiAKKwlpZiAobGUz
Ml90b19jcHUoc2ItPm5yX21hcF9ibG9ja3MpIDwKKwkgICAgRElWX1JPVU5EX1VQKGxlMzJfdG9f
Y3B1KHNiLT5ucl9jaHVua3MpLCBETVpfTUFQX0VOVFJJRVMpKSB7CisJCWRtel9kZXZfZXJyKGRl
diwgIkludmFsaWQgbnVtYmVyIG9mIG1hcHBpbmcgYmxvY2tzIik7CisJCXJldHVybiAtRU5YSU87
CisJfQorCisJaWYgKGxlMzJfdG9fY3B1KHNiLT5ucl9iaXRtYXBfYmxvY2tzKSA8CisJICAgICh1
NjQpem1kLT5ucl96b25lcyAqIHptZC0+em9uZV9ucl9iaXRtYXBfYmxvY2tzKSB7CisJCWRtel9k
ZXZfZXJyKGRldiwgIkludmFsaWQgbnVtYmVyIG9mIGJpdG1hcCBibG9ja3MiKTsKKwkJcmV0dXJu
IC1FTlhJTzsKKwl9CisKKwlpZiAoMVVMTCArIGxlMzJfdG9fY3B1KHNiLT5ucl9tYXBfYmxvY2tz
KSArCisJICAgIGxlMzJfdG9fY3B1KHNiLT5ucl9iaXRtYXBfYmxvY2tzKSA+CisJICAgIGxlMzJf
dG9fY3B1KHNiLT5ucl9tZXRhX2Jsb2NrcykpIHsKKwkJZG16X2Rldl9lcnIoZGV2LCAiSW52YWxp
ZCBudW1iZXIgb2YgbWV0YWRhdGEgYmxvY2tzIik7CisJCXJldHVybiAtRU5YSU87CisJfQorCiAJ
LyogT0sgKi8KIAl6bWQtPm5yX21ldGFfYmxvY2tzID0gbGUzMl90b19jcHUoc2ItPm5yX21ldGFf
YmxvY2tzKTsKIAl6bWQtPm5yX3Jlc2VydmVkX3NlcSA9IGxlMzJfdG9fY3B1KHNiLT5ucl9yZXNl
cnZlZF9zZXEpOwotLSAKMi40My4wCgo=
