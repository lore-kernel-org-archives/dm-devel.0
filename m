Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122588;
	b=3Vvsqvc7eenPV73wBhX1kl1owMiIrKYlsQxexfMwxpCBF4KP1CqAKSgV/s5FtphHV1pY
	 PrmC/6+USROBAYJ2TEar4UMOxmYw9aYxvTIz5RIZ6JTyxeEklXCsGPj4tUxNaDkbOyYd8
	 nDbifjvGbOnUcn3r/ijn/VsUvzyKoM4IDEkM4+uZJsSY8slVH+WqhPjhtX3xHMEayKhRO
	 01jVWy2G5JR8l/1oQA9d9b9JmwwXrSybi6ijvNK8/PYyY6Pgs8FRRxJqbdtWN0Y2f03Rh
	 H9qbBQFNRzsWQBZwaR5mh+6sZ2GPKCKnbZ7Np1KqN4yW0oakSPxPnrUxLGyNXQhB6RQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122588;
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
	bh=290v8Nz8Rjnc+xEy4Vi6ZRZD2DkRetUwaW3OT6aUDNE=;
	b=3FgggmTOlmRmIKG2O251w8l4+0vr6X4oHzflyBrpaPTNJAdLTg9EAMYi8BTp/oa9sOt4
	 vjT22xA2tDF/kcY8v8kdCxjmaOqe/KN3jDvHZm3AzXTFGJC1ROVY5KGIVYjm2l9xrRsJ/
	 PYvXPIKgJqDjQb/75iVZUG4biTXIA9IeW5H2QiKV2ZcN2ASvahaDvdNgzAa7yJk1xnDNP
	 9GmYiM6OV1ipJJekegnSc2sUP30YafVuL2CAmyyaQ6sKWCm00u36yGDp44z8eBCW/ipgy
	 ovySelbLY5ZSk1BdTz2O8g6/s0tDoCkoW6+MtR+EfT5B7m9kJHd3AguVNWr7ahK2qhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=vNCTWf0Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.1
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010001.outbound.protection.outlook.com [52.103.2.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D959606A335
	for <dm-devel@lists.linux.dev>; Tue,  1 Dec 2026 10:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D959606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=vNCTWf0Y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BV5EfJm9IR8wH3AelaffC0+WUcp+Ws/5GArjcwWIbbyX9wpL7sURM0YASfR7djNJGzZew4khVwkkr7HjpkWcCq1+ucVw/vPKtmi/QOm+znYXKUbIQKs+U6Apca2Bp1Q+Jky+BGP+KyuacRy0LcKgZ0ul/TxXfZQcXDGrFNd7YQyDyO85UvXyGvohqk6f55UbJPOBRNopXsZFjq5njWeMpuDKohW5LIMktAcBw36iJMZxY3N7+g6DH5GJ5K8yL0lWDRpqE7R2dE3T20pQd3IdC2l2+tMIRyNYDKcCqXoRvmmo0egkoJ/FJQOgsQxvywIl0GrE0TN8PAQ5hiF9BGe8CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=290v8Nz8Rjnc+xEy4Vi6ZRZD2DkRetUwaW3OT6aUDNE=;
 b=wzdWPL1B/LnaYcK6RwCN+ex4N/U/14w5EIFfSGIGBqF5EPuBDD+BcgA9wijQ21V7VCUEm0bUpizvSuUniHNypFTsFBShZs6Kqq+aBq0/xeB+9GJQIwQkUHK3yfVV++bG1EO/Ti6y5H4thbrxrN44jclhU6ygDb2lGEFycXuOA1Avm7CpfDUhhrsn62aI8ND1cDOHg6weNIFXzgBlcmSxK2FGg9CAdyaWgAN2P6fQHll2QuaRVM7+yhjRA8DWG3vNJFeWRLRmS4KTbckVBYz7kWZ/t1nS8MQbUnPWkgdsMlos1oAZZE2s4d4y878Pz/eHlMzZz2/FJ53vzLZl2M9vJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=290v8Nz8Rjnc+xEy4Vi6ZRZD2DkRetUwaW3OT6aUDNE=;
 b=vNCTWf0YaeXt93u59ffISVgwEbgUev3hxAGNPA/QAZcdgn/3vsFX7nD0ANkQbpezrpNdS5Uf6r4hraSDFJKtl6ddFBtaNbHm4DCSObAfB+DVz8eYn9mdn+o1MIk8ihRfpSIOA0caj82seBcWkNUQQmG4F13SoUpTGlUk+Afq1KJqonMryIlOMzNFZilw2l/1ufiLhK5zcFK6Y5H3RD+gStK6NBRBmcddn/CUf2bFTbpD69RVnDiFO2tLdWhOgiiPI7Sea4JhVUe/TwU2Y0cjL7DSymYBpxoV9y11o0v3RjovwTdSwHQPlBNeUI61B55ICCxf4I2djvi1upNIC2hUSw==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by DS6PR05MB356047.namprd05.prod.outlook.com (2603:10b6:8:529::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 10:56:26 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 10:56:26 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski
	<bmarzins@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Damien Le Moal
	<dlemoal@kernel.org>, Hannes Reinecke <hare@suse.de>, Yingjie Wang
	<x-professor@outlook.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH 3/3] dm zoned: handle labels that are not NUL-terminated
Thread-Topic: [PATCH 3/3] dm zoned: handle labels that are not NUL-terminated
Thread-Index: AQHdgYKcPCvpofJmakaY47Ypidq0og==
Date: Tue, 1 Dec 2026 10:56:26 +0000
Message-ID: <20261201105625.117301-1-x-professor@outlook.com>
References: <20261201105558.117053-1-x-professor@outlook.com>
In-Reply-To: <20261201105558.117053-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|DS6PR05MB356047:EE_
x-ms-office365-filtering-correlation-id: fc3c46c4-6a3e-4037-714b-08df4f99bf3b
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|22091999003|24021099003|24121999003|12121999013|4140399003|25010399006|38102599003|31061999003|19110799012|8060799015|8062599012|41001999006|51005399006|12091999003|40105399003|26121999007|102099032|3412199025|440099028|1710799026;
x-microsoft-antispam-message-info:
 =?utf-8?B?QkVycEtKelE4N2RIOGxrblhZQzFyM2hiamFtRUhtdVc1eXZIbVRrb3pXUWN0?=
 =?utf-8?B?ZjRrNnk3MGFsVFpIaVlLdzluVUU3bm43c2hHbGNuQTErWWV1Ykk2YTJlUy9R?=
 =?utf-8?B?VU9EZ1FuV3I2YmNZZlpqbENPZ0NielpqL2hHR1IrTDI1cURTZGt2TzArUkRh?=
 =?utf-8?B?QlJOL0ZqZ2dlb2RXdm92blRJS3h6S1hHZDl0a3NwZ1dOZDY0Q0RBMXVsa1Av?=
 =?utf-8?B?SXpwTEtEWEpwaUZoYk1aeCttQnVmbTN1VmFIRlNvTXRpQ2RRejdlQXZQelE0?=
 =?utf-8?B?Qk40UjFHVlhLZ29OaDV3L29XRFl4KytYVTRXZE1YKzdCc2JPSjVMK3FCMlpt?=
 =?utf-8?B?UkRUWHlpMU96WkFPcFgvbTVpbVkyUTBneXROWmkyOW03aGNMeG1vVGk5eFRh?=
 =?utf-8?B?SGw4RHVSbFVTaXBNZGhUM3lRWXN0dGhPQ1g2T3k0RzFYTnU3WE5XRDlycmZ2?=
 =?utf-8?B?UUhPT2s0bG4yb1V0YURvZ1E4RUpkcjV5MTJZQks2WEFRanNTREVnbGduckEx?=
 =?utf-8?B?RjBzL3VaSXVISUZCNWl2d0t0TjdNRHZNMVBvbDN1ZEZUc0ZIa2hDZjRQMGYx?=
 =?utf-8?B?dWxzeTF2a1dRWUwvKzFseVM5QVN4bkNma1dNYUFaeVF0MDkyU2tteTJGeHB3?=
 =?utf-8?B?TXRka3FrWFI2eHRqUkFqTDFiVHJZc3FPQ3NxaUE2WE1NRG9Nbm9TSlZGNTMr?=
 =?utf-8?B?ZVpML3crUVhjb0tyTjB5Y2JTejdVTnIwSEIydFc1dGs5MTVMcy9kcE9jYzgv?=
 =?utf-8?B?NDFBK1h6cHdva045SWNCd0tlcG9iR0hBYkFCR2NaVU5jU1BwSGFZa3E5eGNV?=
 =?utf-8?B?bWthTEpFdllBNXI4VmY0RDByMDh3WHpicWExTGhXOHlQRkFHVDJ5ekxyb2J4?=
 =?utf-8?B?QlpXa0JSY2NSa285dVhaTS9qWmVML3NxMlJqTGFjdldFUS9LbnpJWEhRYWl4?=
 =?utf-8?B?OHZJUElJbVJhd1pmaUJucHpsdnk2RkxnaVl5Ym9IOFI4eW1vYmVJWFMwNWJN?=
 =?utf-8?B?WmJJeHV2V0dlV3MyV3JsbkV6T1dWMjA0Q0E0bGNTM1RRRTgrVjJuVGU0bmtR?=
 =?utf-8?B?Zy82OVV2d3BTMzlnK1d5TFpHTVV6amdVQjd2dEE5OEZQWDg1OFEyR0QwWTkx?=
 =?utf-8?B?UHI2cERDL1Q0dzVCaW9veTlpVVhWdmFOMjhacTV5UjVhd0xsSzhVS29GREhK?=
 =?utf-8?B?RDNDeVhQVS9aM2RyTGRINWw4QWhTTkNHK29zdHlMMjQrYlFmREFXdS9EV2R6?=
 =?utf-8?B?WVEwRldLNjhBTVc2R2tURldGL1FyUlRpSFI1L1d3MmluTGFjWTFlaFJHUm1Y?=
 =?utf-8?B?QkpZVTgzaXQ4QXBmZE40YjNyU0YyN3JkS1R2Qzh1dERhYUUyRU5GeTB2ODdT?=
 =?utf-8?B?VnZiMHBwVGJ1bzVrSXh2cUJpRjdmZHlnN3gzdHFTUXdvdlBzMHlhUDZtNGlB?=
 =?utf-8?B?OWVFRnpIeFpKYk9MV0xmc1NUSnNSd1MrcXBwM1pZQXVudWlWTXBJbVFqczZ4?=
 =?utf-8?B?WmgvdmdNcmRkKzZHT3Jvb3I3TGlZYzNNOFRYMm9nMllybUtnNHJjMzdRakpV?=
 =?utf-8?Q?JMgGmWpCZzNEj75/gSTYlxJpoQUFIQ8DBvWEeA0g2Lrnig?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MWY3b0FBdEFHZktLOGR0b013VzNtOXdHWmtCMDFqdFhFYWdpTmtqRFBFL1NG?=
 =?utf-8?B?NnBQOEljUWNOLzlHVjFGQjRaS3Z1MEp0WkV6cmF0ZncvNlVGVFROdktpVVUr?=
 =?utf-8?B?RVlYL0Z5REhUN3lETEdLeVJhd29aMEx0UTQ0YWpudWRzcFFiTHZ1dGVVam5h?=
 =?utf-8?B?K3ZMQUZVRTF1ZGpsditqYXJYcDlkc3lYZTlmS3JCOUZ3M0Y0NHlqdS9kZHQ5?=
 =?utf-8?B?bSsrYndPakd5WlBWck00aURBTUVVZHFzM1ltR3A0dm5ROEw1STV3b3UxSFlu?=
 =?utf-8?B?WG42ZjR0ZW14YTAwdEJlN01sREt1RjdoRk1OdjRBWUQrSWtIbnZtZUhUem1X?=
 =?utf-8?B?Q2l5RjBCM3c0a1hlSmFwVVpIQWN0SkE4TTN0aEVxOTgyZCtZVXIzdGw1Wk9E?=
 =?utf-8?B?QXJPNFd3SUZvRzZTeDJBbFRGekdsUTdwUnNOZ2xjTDZKS3pRWmVBaHhmRTJ6?=
 =?utf-8?B?aXBNT0k0aFhPalJBS0VBSk5VbHcyMkR4Rlc0b21sQXVBR1AvbThVTHQwZFQx?=
 =?utf-8?B?cmUyR01SSHpYYWFaKzNIUFUxUUhURVBxVWpBdXVrL3JvMDFRblpHRXBTc29N?=
 =?utf-8?B?Q2NYZzFrWVZCY0plRkFZaHE3bjFFYWpMMDM1TytLT2oyT04rMy8rdGFZMXFu?=
 =?utf-8?B?L3JTTmVrQWNJUHJEUE9VMFBBeDBaZHc0UzJFV2pyVHhJZ3llVzhiR011MzZW?=
 =?utf-8?B?Z3REQ09janpJS252dzZ1WTI4VVVTQSs3enMyclRNQllTZEgwTUFzcS81QU1Y?=
 =?utf-8?B?T0hVZTdRR1pDVFpjbEh2L2Q0eElsUW84cXpxdjRGcXVpS2EwdmppdTVKTFJ3?=
 =?utf-8?B?NFRJbkZIRHBnQ2dYcTlZSGJsL2lPWnRUd1F1bmIvOFVTUW9mUlhqVTNSZmRx?=
 =?utf-8?B?WGo5V09TSWtmMTZVSE5XODZrOW9hcFkrVTNKMFVZeW9OdG1zNzhodU82MHhS?=
 =?utf-8?B?NHBWWExTVGRYVWRYc1ovaEFMZnYreUcrQ2U3M2VqbkJmbXpKTUdYWjE4S2V2?=
 =?utf-8?B?M3FzRzlTek9LdUZzTUkvek1COHExWUZ6RDNjQU9Ka09rOG9ZUC9VdlowZ040?=
 =?utf-8?B?bDhKandONTFoczM1OUJiOHppdURrb0RSZkFHU1RNUy82Y0FhdnNFTVcrRlI0?=
 =?utf-8?B?UTkxL0dHdkZueTNCbllPM3BKc2oyWXZnQWsyeDRub2d6ZzJiUmxGdmhEK1pC?=
 =?utf-8?B?WjRqa3NmY0xXZmUyRStDSGcyK3g2ZUwwQ1kxL2JoYW1YSlQ0YmErbThubkQ4?=
 =?utf-8?B?TFRQdFd4U1RvbG96Qk5TbkhMMW5iSUgzYWdRSnpvRFpPYW90QzR4MGQyeURM?=
 =?utf-8?B?OVUwVWxSQ0JpbnhsOGYyVEhPa0FaaS81WDZFVnNoOEkxcVpDNnZqbFpqcEQz?=
 =?utf-8?B?TktZbVkvUDIwV2RmTjNDRGp4bGlWK3VtTnhzRFlzb3RQRWZnSGYvUEdVckJE?=
 =?utf-8?B?QjQwS2VZaVMyekFhRVlDbnU1SkF3RHZiT2hNKzNyV1JQZjVEOFk4TUhVYU9z?=
 =?utf-8?B?YVVQdHpXN0pFTW1WbUVoTFc0MUp2SEhDdzJJR3Uwb0NmdmZRcllnd0FUU25M?=
 =?utf-8?B?eDJEaXlRd2hWakpjM09qb0NjUDR1a3FFWXYxUTd3c1EzN0lKcnNxNDhpc3Jy?=
 =?utf-8?B?b21qNVovWDd3anhvMHlhS1hLRisrbU1LM2Y1eDBrcXRlTnYwT1dFdlpaUTVI?=
 =?utf-8?B?ZWJ6VWI1eERDeGtXRGxtbGw4Si9SamlBVjdWOGJxb0xjWERvYjB5eHFndjY4?=
 =?utf-8?B?dnZQS2lLSm9QTkYxUTZ2aWcrWitzYXhybmxxRTVSRDZrRUhlYVRJL1Rma2F5?=
 =?utf-8?B?K3pFMWg3dHBGTEZzRXp5R1RNajByaHJya0hrMis2WkxXeUNCeUFuNXRVOHB4?=
 =?utf-8?Q?ZWyGm1SyVQpH7?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: fc3c46c4-6a3e-4037-714b-08df4f99bf3b
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 10:56:26.6225
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR05MB356047

SWYgdGhlIGxhYmVsIGluIHRoZSBzdXBlcmJsb2NrIHVzZXMgYWxsIDMyIGJ5dGVzLCBpdCBpcyBu
b3QKTlVMLXRlcm1pbmF0ZWQuICBJdCBpcyBjb3BpZWQgdG8gem1kLT5sYWJlbCwgd2hpY2ggaGFz
IHRoZSBzYW1lIHNpemUgYW5kCmlzIHVzZWQgYXMgYSBzdHJpbmcuICBXaXRoIENPTkZJR19GT1JU
SUZZX1NPVVJDRSwgdGhlIG5leHQgY2FsbCBvZgpkbXpfY2hlY2tfc2IoKSBjcmFzaGVzOgoKICBz
dHJsZW46IGRldGVjdGVkIGJ1ZmZlciBvdmVyZmxvdzogMzMgYnl0ZSByZWFkIG9mIGJ1ZmZlciBz
aXplIDMyCiAga2VybmVsIEJVRyBhdCBsaWIvc3RyaW5nX2hlbHBlcnMuYzoxMDQ0IQoKSWYgdGhl
IGxhYmVsIGRvZXMgbm90IG1hdGNoLCBpdCBpcyBhbHNvIHByaW50ZWQgZGlyZWN0bHkgZnJvbSB0
aGUKc3VwZXJibG9jaywgd2hpY2ggY2FuIHJlYWQgcGFzdCB0aGUgZW5kIG9mIHRoZSBibG9jazoK
CiAgQlVHOiBLQVNBTjogdXNlLWFmdGVyLWZyZWUgaW4gc3RyaW5nCiAgUmVhZCBvZiBzaXplIDEK
CkFkZCBzcGFjZSBmb3IgdGhlIHRlcm1pbmF0aW5nIE5VTCBieXRlIHRvIHptZC0+bGFiZWwsIGFu
ZCBsaW1pdCB0aGUKbGVuZ3RoIG9mIHRoZSBsYWJlbCB0aGF0IGlzIHByaW50ZWQuICBkbXphZG0g
ZG9lcyBub3QgY3JlYXRlIHN1Y2gKbGFiZWxzLgoKRml4ZXM6IGJkNWM0MDMxM2ExNCAoImRtIHpv
bmVkOiBtZXRhZGF0YSB2ZXJzaW9uIDIiKQpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwpTaWdu
ZWQtb2ZmLWJ5OiBZaW5namllIFdhbmcgPHgtcHJvZmVzc29yQG91dGxvb2suY29tPgotLS0KIGRy
aXZlcnMvbWQvZG0tem9uZWQtbWV0YWRhdGEuYyB8IDQgKystLQogMSBmaWxlIGNoYW5nZWQsIDIg
aW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL21kL2Rt
LXpvbmVkLW1ldGFkYXRhLmMgYi9kcml2ZXJzL21kL2RtLXpvbmVkLW1ldGFkYXRhLmMKaW5kZXgg
NjRlMGVkYWEwMDQ0Li4wNGFlOGUyYjM2MjcgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbWQvZG0tem9u
ZWQtbWV0YWRhdGEuYworKysgYi9kcml2ZXJzL21kL2RtLXpvbmVkLW1ldGFkYXRhLmMKQEAgLTE0
NSw3ICsxNDUsNyBAQCBzdHJ1Y3QgZG16X21ldGFkYXRhIHsKIAl1bnNpZ25lZCBpbnQJCW5yX2Rl
dnM7CiAKIAljaGFyCQkJZGV2bmFtZVtCREVWTkFNRV9TSVpFXTsKLQljaGFyCQkJbGFiZWxbQkRF
Vk5BTUVfU0laRV07CisJY2hhcgkJCWxhYmVsW0JERVZOQU1FX1NJWkUgKyAxXTsKIAl1dWlkX3QJ
CQl1dWlkOwogCiAJc2VjdG9yX3QJCXpvbmVfYml0bWFwX3NpemU7CkBAIC0xMDI2LDcgKzEwMjYs
NyBAQCBzdGF0aWMgaW50IGRtel9jaGVja19zYihzdHJ1Y3QgZG16X21ldGFkYXRhICp6bWQsIHN0
cnVjdCBkbXpfc2IgKmRzYiwKIAkJfQogCQlpZiAoc3RybGVuKHptZC0+bGFiZWwpICYmCiAJCSAg
ICBtZW1jbXAoem1kLT5sYWJlbCwgc2ItPmRtel9sYWJlbCwgQkRFVk5BTUVfU0laRSkpIHsKLQkJ
CWRtel9kZXZfZXJyKGRldiwgIm1pc21hdGNoaW5nIERNLVpvbmVkIGxhYmVsLCBpcyAlcyBleHBl
Y3RlZCAlcyIsCisJCQlkbXpfZGV2X2VycihkZXYsICJtaXNtYXRjaGluZyBETS1ab25lZCBsYWJl
bCwgaXMgJS4zMnMgZXhwZWN0ZWQgJXMiLAogCQkJCSAgICBzYi0+ZG16X2xhYmVsLCB6bWQtPmxh
YmVsKTsKIAkJCXJldHVybiAtRU5YSU87CiAJCX0KLS0gCjIuNDMuMAoK
