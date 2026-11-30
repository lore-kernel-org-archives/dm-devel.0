Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055426;
	b=GErD4C0KxkJu837qh8iOeg9ttYYiiCn7w6V8/oWHGiWkw2/d0gmigy5qn0LJu0xR5M+A
	 mbfpaSMEaXPD/v5eZ+iMb8PWI+htTSNggEVbNYNmGEZGtRIlH+rEfRNb/9IF/bmN1Lfq9
	 LNs66rlQGWjaKmD+tupfo/MEXDhqmqFV7Y0kP3dXvWczHNJxeHN2qgYawhEk0rthJCQLV
	 znkUW/Hdh2Q5dXRMcd+DNumSttqI77h2hPrnZ5HGCMntFBbqqE9l4sRR/2UbcZbMcR3DZ
	 QD44IT3TWpb8+Za1Fkq2zlCR1stJ5AkZEwfn8MvNBj1bm7Ja3g7rN14Z+VAzOjn69WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055426;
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
	bh=mk8A5JuZYFd95m4/AzoD5/6jJT+8X59FmBfxdF4OKx8=;
	b=cGaBmGHFVgpsfbg+9O1euTh67zca69ekp83PgAwiNdlqbDqj9DF9QhFhxZZYABOAwq5x
	 lChbmRq+rWkemL5jVS04WVDAXX5hrCOrdJlIXp2Qj519TBk8D44n2YCiiAEulpv/frSmk
	 0PeKLOjUhU+7FbFgk/BEc9OVv8263ar7mFYEQFJTj6iNGmlRyxDSDG4G861cdPfphIxv8
	 GuHBFTe1CErz806CClJm2mxsrRtt09K+hNBxEHYgC2+I9nzKE7MoH5XhYEjY2jHNHhPQc
	 6CcC8pW394IaQN3N/nB0zDGc+TdbEb8AzvLbtQg+rJvHepa3gXHuoFzWme59Io9h07A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=IhkVfT11;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.44
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19013044.outbound.protection.outlook.com [52.103.14.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B22C606A325
	for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 16:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B22C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=IhkVfT11
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lMff7nvMXyDW2aVSImu6ciypiW0Y8WJpiN+MVE55EmcxPHAAlWahgZ3bQQA2Vs63shtRcouSIjW9PQPv6dEtv4KCL1DJXAZpQ6WkFDq318DEt46Le1b6i8EQ1SKQ16hTK89B2b6DjJ0uRrLoQMzfqLgxbXP+RUIj75cEGpgmgAsY7NSSmqbUEhqydO38i0eszfmiVV5Wq7zeMZGBj5i8atwSZXHCjIxd4mD/J6WalGGh80VElSG2AZF+YmY77Ekw4YgS0bwwp886yoX3Rkh87SWxmEkSSk8s6htDD8wh+3eg2GiUFwQT9MY4FvBeuVFM/PMd2vbhGFylL5Qm7S74Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=mk8A5JuZYFd95m4/AzoD5/6jJT+8X59FmBfxdF4OKx8=;
 b=ER/UivHNoxytjvkIrOfyIlJ0khO6GxGfa8dGVTazmlzvhBXaub0gDbGkR5GbgnnpBf30Bu/osxvCGf6d0zZuNlyxfyBKfUyQCRv2u29BKz5lmQXm09ZsOd20S3fQttOIHPavFOhcd+f/dcMuf4MOvTn9ggMdWofzfPFmY9BiSKFkIT9SwPZzbtAjyo6vmIEeaSd2BlADICmR59FIghQylb0vckxbMUdAOeCdoaAJ/Fst8lHo+geNfaLR9g7klFu/fl2vpdQfeFDpblqCmWXmgEXncBTUwIe1GNaZ2i5XrKeqDG6DNgNpCmZ8r0R3Noxs69BWyL9vjPfKVfrVSMUKIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mk8A5JuZYFd95m4/AzoD5/6jJT+8X59FmBfxdF4OKx8=;
 b=IhkVfT11Bn052hMQl1OmGahuBs7Dieqh5hrlQWAI+klG7Fc8RD+KPnwAnHzyQ6pfa5cFyMaPfsvK3Q3Oehu0w0yfdXkOauMOKdGiG4WtRnvM5pGfa9FD88v13bu9n9NMct7vnKPt6K3VpfCifwh49uM0GXEUrzn2ROPUdgt4c6vsoaRoOH3a6xPeCMLhIucFq0JvH8Fl+cFEPD405zIT0QJz2LdMCdmy01CwTmAWfaHA2/Xq3yDpjZH+Oo1mVsFKE4UAwOjgeWaXBgHwWILoRmc4jf4r3u+BB4LTXbaBaC2PCMCB6riKjfQHMdF8ZXhzrpoxtVi01+VXH4++cdQx7Q==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by PH0PR05MB8092.namprd05.prod.outlook.com (2603:10b6:510:97::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:17:02 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:17:01 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski
	<bmarzins@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Damien Le Moal
	<dlemoal@kernel.org>, Hannes Reinecke <hare@suse.de>, Dan Carpenter
	<error27@gmail.com>, Yingjie Wang <x-professor@outlook.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH 1/3] dm zoned: fix invalid free when reading a tertiary
 superblock fails
Thread-Topic: [PATCH 1/3] dm zoned: fix invalid free when reading a tertiary
 superblock fails
Thread-Index: AQHdgOY6an0pycSoRU+O2xC/xfG6dA==
Date: Mon, 30 Nov 2026 16:17:00 +0000
Message-ID: <20261130161700.3536656-1-x-professor@outlook.com>
References: <20261130161425.3535695-1-x-professor@outlook.com>
In-Reply-To: <20261130161425.3535695-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|PH0PR05MB8092:EE_
x-ms-office365-filtering-correlation-id: 1224cb38-8d27-433d-aa8b-08df4efd5d5f
x-microsoft-antispam:
 BCL:0;ARA:14566002|22091999003|31061999003|25010399006|24121999003|4140399003|15080799012|12121999013|19110799012|8060799015|8062599012|38102599003|51005399006|24021099003|4302099013|3412199025|440099028|102099032|1602099012|11031999003|12091999003|10035399007|40105399003|26121999007|1710799026;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?m4hxkv6YYBYTnYa9Vrqiq/G4niNlvuFJBFCrYpOIio02sX28un5NHR7nAW?=
 =?iso-8859-1?Q?qmfkf6z3r/7XSwOPs4a67PkVIFI6oaICIYHNmwLPue1l5/ur5QtUnKJBIZ?=
 =?iso-8859-1?Q?CPCD4ty9iNCCMnsXwdr+bjlKmcaOPBKsxlaDHL+AdreOGnmwhZLXImf8x6?=
 =?iso-8859-1?Q?gfpbYFrHUwpgK/bKSU29KJDOBWmvpt4gaDFtp+lck9Gn8NtiRgELF5edLy?=
 =?iso-8859-1?Q?RsHsRY513yfkwARg55jzh+MURh4SHF5pNjXNnBS/AktZWzdFedA3NOnLDf?=
 =?iso-8859-1?Q?wfmTD+bLz2xHwNMZIyvVwxzLLT3QXGipwAdWdqt3Ndei/R+7TPinq7Q17c?=
 =?iso-8859-1?Q?SVBcho4t9fzyQQqFl1mfmn9rZsiRDmVAt1EIGq+Icz1VafpJdns+ZIFsoJ?=
 =?iso-8859-1?Q?QIPuJTX9RtWTpFM7w0dRsEXrOXfiuH9YlorVA2FivaV6S7/5MtIaC7Cl7M?=
 =?iso-8859-1?Q?n2zEA0SZQJEfURhZGDKM3POV6I8gAg0vHfkxZKLHnZRqBR6VXXvsrU5h34?=
 =?iso-8859-1?Q?1Mu4OBIjfL9hQKteWvXtRp1CHKRfT/QKaIdJet2MaNtHCXHv7XCh3ZAPe0?=
 =?iso-8859-1?Q?I3t6QQqX2N2NBQQMiYKfD5+UE+g9IjOnzEJZU+G13C1hs6qptRvbeHHV8+?=
 =?iso-8859-1?Q?REVnlKtUsnTHuyiMXkhuLF1G2qdNkC0BvNTQPepwEFg4ybR2i2kqCqORQ2?=
 =?iso-8859-1?Q?VYriv1/9IpUqbeUO6E6oNaVA9jZke5A+1PJg2VagiLvTPoQ21dPbRE84fx?=
 =?iso-8859-1?Q?OIUo9fKi3CsOpoxb3ORPaJSvw0WWJj3QGeZwDeDwipPADZPO2Ctuow9Fmu?=
 =?iso-8859-1?Q?L04ANSYV81HYzagkCK8xpJOmoXgzHR0BMG7kY1RBHYePDBjSMf6nUL0yz0?=
 =?iso-8859-1?Q?PiszTslAhf2mH0dQmFqi+R1ioM0mj4ut+ZX5E8VneR844tHZr9MKupqdFD?=
 =?iso-8859-1?Q?V8aPSyw4PSEN8rRNqiT5OcuoAXHsMU+Y1kubvJKJol9G4P5Cj5Im9kMabj?=
 =?iso-8859-1?Q?FeuGuB7yzvnZiVPM77mMhXWvOou5MV95e5DLTP/sV+lAZZdCBkOR9rFPaD?=
 =?iso-8859-1?Q?KdQhwU7XSkgjyFvTzV/4y+E55pacOcpDS+FWjOGnP1Rae299jgFRDtch+Q?=
 =?iso-8859-1?Q?PyMoAPPE/1+ibur8wLE8VdHWuK9GouHzbTgTN6XKIP3AyTvCj1bgoQfA07?=
 =?iso-8859-1?Q?w6gh+2ZMpcLvBFuZ4C7f+xW+rNEIknVF+Kb165ImaedeqcVThyvZ53SsBm?=
 =?iso-8859-1?Q?9qCSM9KcUCInreRIiR00TmUehxOaQXJYzfB/uS1uY=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?URgoYJCtv56uoWXULSaTcmiVVrUe8jZ2spuVyc1vdaHlFe+Wz1kTkhFo4E?=
 =?iso-8859-1?Q?viLoiX7+3PAri7aTzqRJSe4Xd+ISvkqrcISl9PIiq/c+5QFhyikZZ7MPQc?=
 =?iso-8859-1?Q?OSjyy2akjt+QG+Obt+9U5Gwqq5ObhirbVEiYzd+DYZ1AV6u/5YR90y4t2a?=
 =?iso-8859-1?Q?DWklwSlmGN5/o1+VPQ+ID5ElnWGkeSs114taA3iRakTv5RSnTWaUjzX4tV?=
 =?iso-8859-1?Q?8ZYoYLBX02qpGZ9aX7SJiONDG5yBv9qWfQau12kQxb0KeZ/nv6VLj0EMEI?=
 =?iso-8859-1?Q?gAicPz3IGPStSx0Tgtfd4Rp8/K41aFCJFR8n6lNchHHouejeNPrWIh6+PQ?=
 =?iso-8859-1?Q?apOpeA+ErTIg2OvnzquohffPcVnPlmm3j2jRuwNIUrxxl0ZJrLipzoxAGx?=
 =?iso-8859-1?Q?ME3V/KD9Ey2/3AT987lCQb9KJWqI+RJRriYapNP45wjS/YxZn8ZIM/Q+Le?=
 =?iso-8859-1?Q?CTJ1Zl4YRwJgeQmxzyv/NQOT167rh7/57I38JgylWjI0wRB1rQXdMTz+C1?=
 =?iso-8859-1?Q?XFexk+jZuew6gmKEWifyc/KajK0UEzGG3Iz4QlEZ7etvZyHVPuDll8KBHS?=
 =?iso-8859-1?Q?8Rj4OuGw3HimwrF060Wknss1neAWd08gXnBZ59hrRVy0wpGFu+IQ/VV5Rg?=
 =?iso-8859-1?Q?vwScZAyXnO3IFtgrqmt0GT4o+HpMHiJ0ycUHxHtWESPrf2/ySTZV1qg6WP?=
 =?iso-8859-1?Q?GJzO5ubks/AJgu4VhoJLNE03QqUFlxyM1RD4o+jfztZ0XZMP+X39ZMgaUI?=
 =?iso-8859-1?Q?Clt6LoVKRQReZU3IAOD0p1VO/QLkzA9UPGfBISztucuphWuVso8bx2ejc0?=
 =?iso-8859-1?Q?0pxxQ5Om//whxlhmYZMF+MQXfxX9EHixqp1kgQDZh90o1sWhEzD+O0BSTY?=
 =?iso-8859-1?Q?kDrJV6Xrjb7uCYrhR/rxpu2iKwCzYxuG57f0rPKFl4Auk7kN/z1EEGzc6y?=
 =?iso-8859-1?Q?rCsR4aHrynelfiSCLXWbS8f4gKMuA+xJoDdi3PKznQeoN4x0Nch7iYOymR?=
 =?iso-8859-1?Q?iCT2kavG/SKAwt+jlv2q1YF7nnunLXYuClRvXn2AXjJ1fToEH26LKxD0KV?=
 =?iso-8859-1?Q?rsNb0qnJYrqoTu7JusHx+O2rwB2/26IfCj+CikUzCQOMKEjVFXleI0A6LV?=
 =?iso-8859-1?Q?93p7OJchas5nG3gyFBoe7tRt6hF+7W/Ut8tTDu8NwoZl8O0xQF/bHp6a36?=
 =?iso-8859-1?Q?kdPvI9cNneroFoQ0jaooaUjEU+D0xmhjzJfKvBxGvxGFFXCE9x0rbXdu8j?=
 =?iso-8859-1?Q?VykiQOIvJHkX2BShtgnMeCWat4xQlUt/sMMXbAmw5Y1f+mghOshbEapei3?=
 =?iso-8859-1?Q?L1c6EhIP7Z8Kgaex9dZQc47wiEQ11dD3HQm7A8+ehQ3cHDvuw3FVre4/mP?=
 =?iso-8859-1?Q?7Df/WxTVDqsfYIEbBYkXO54qxSDSVaEhVOB6wDfcJ9kJoU5EKJDa56TLG/?=
 =?iso-8859-1?Q?Y3Sebkf9JT9bfkGq?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 1224cb38-8d27-433d-aa8b-08df4efd5d5f
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 16:17:00.9195
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR05MB8092

dmz_get_sb() does not leave a block to free when it fails.  If the read=0A=
fails, it frees the block and sets sb->mblk to NULL.  If the allocation=0A=
fails, it does not touch sb->mblk, which is either NULL or, after the=0A=
first iteration of the loop, points to the block that was freed by the=0A=
previous one.=0A=
=0A=
dmz_load_sb() nevertheless calls dmz_free_mblock() in this case.  A=0A=
read error on the first block of a zoned device therefore results in a=0A=
NULL pointer dereference:=0A=
=0A=
  (zoned1): Read tertiary super block failed=0A=
  KASAN: null-ptr-deref in range [0x0000000000000040-0x0000000000000047]=0A=
=0A=
An allocation failure can result in a double free, as reported by=0A=
Smatch.=0A=
=0A=
Remove the bogus dmz_free_mblock() call.=0A=
=0A=
Fixes: 5d2c74f3ddc0 ("dm zoned: allocate temporary superblock for tertiary =
devices")=0A=
Reported-by: Dan Carpenter <error27@gmail.com>=0A=
Closes: https://lore.kernel.org/dm-devel/ahrruAVoUpDmh6Cf@stanley.mountain/=
=0A=
Suggested-by: Dan Carpenter <error27@gmail.com>=0A=
Cc: stable@vger.kernel.org=0A=
Signed-off-by: Yingjie Wang <x-professor@outlook.com>=0A=
---=0A=
 drivers/md/dm-zoned-metadata.c | 1 -=0A=
 1 file changed, 1 deletion(-)=0A=
=0A=
diff --git a/drivers/md/dm-zoned-metadata.c b/drivers/md/dm-zoned-metadata.=
c=0A=
index f7aa04954d2f..1168537bb70d 100644=0A=
--- a/drivers/md/dm-zoned-metadata.c=0A=
+++ b/drivers/md/dm-zoned-metadata.c=0A=
@@ -1327,7 +1327,6 @@ static int dmz_load_sb(struct dmz_metadata *zmd)=0A=
 			if (ret) {=0A=
 				dmz_dev_err(sb->dev,=0A=
 					    "Read tertiary super block failed");=0A=
-				dmz_free_mblock(zmd, sb->mblk);=0A=
 				goto out_kfree;=0A=
 			}=0A=
 			ret =3D dmz_check_sb(zmd, sb, true);=0A=
